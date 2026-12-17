import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/364/548/135/539/364"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/548/135/539/412"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/548/135/539/426"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/548/135/539/440"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/135"), (some "551/139/298/545/135"), (some ⟨2018, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/440"), (some "551/139/298/545/135"), (some ⟨2018, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/460"), (some "551/139/298/545/135"), (some ⟨2018, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/32"), (some "551/139/298/545/135"), (some ⟨2018, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/548/0"), (some "551/139/298/545/135"), (some ⟨2018, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/0"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/135"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/252"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/412/549/364"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/412"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/426"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/440"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/460"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/479"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/1"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/18"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/32"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/549/64"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/0"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/135"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/412/548/539/252"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/364"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/412"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/426"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/440"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/460"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/479"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/1"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/412/548/539/18"), (some "551/139/350/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/0"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/135"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/252"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/460/549/364"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/412"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/426"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/440"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/460"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/479"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/1"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/18"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/32"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/47"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/64"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/76"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/460/549/89"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/102"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/113"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/124"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/136"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/153"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/164"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/175"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/186"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/197"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/208"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/219"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/460/549/230"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/241"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/253"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/264"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/275"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/286"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/297"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/308"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/319"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/331"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/342"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/353"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/460/549/365"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/376"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/387"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/398"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/404"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/405"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/406"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/408"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/410"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/411"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/413"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/415"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/460/549/416"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/417"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/418"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/419"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/420"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/421"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/422"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/425"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/427"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/428"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/429"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/432"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
