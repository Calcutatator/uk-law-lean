import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/440/539/11"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/12"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/13"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/16"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/17"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/19"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/20"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/21"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/22"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/23"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/24"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/25"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/440/539/26"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/27"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/30"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/33"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/34"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/36"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/38"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/39"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/42"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/43"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/44"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/45"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/440/539/46"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/48"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/49"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/50"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/51"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/54"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/56"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/57"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/59"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/62"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/63"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/65"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/440/539/66"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/67"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/68"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/70"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/71"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/72"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/73"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/74"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/75"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/77"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/78"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/79"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/440/539/80"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/82"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/84"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/85"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/86"), (some "557/142/96/545/364/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/89/135/494"), (some "557/140/464/545/135/0/500"), (some ⟨2019, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/89/252"), (some "557/140/464/545/135/0/503"), (some ⟨2019, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/440/539/0"), (some "557/140/397/545/252"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "556/139/164/548/440/539/0"), (some "557/140/397/545/252"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/0"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/135"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/252"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/364"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/412"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/426"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/440"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/460"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/479"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/1"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/18"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/32"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/47"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/76"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/89"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/102"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/113"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/124"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/136"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/153"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/164"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/175"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/186"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/197"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/208"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/219"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/230"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/241"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/253"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/264"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/275"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/286"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/297"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/308"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/319"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/331"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/342"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/353"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/365"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
