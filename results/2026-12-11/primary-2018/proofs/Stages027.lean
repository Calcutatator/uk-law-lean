import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/548/0/539/342"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/353"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/365"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/0"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/135"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/252"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/364"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/412"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/426"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/440"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/135/539/460"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/252"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/549/0"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/135"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/252"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/364"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/412"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/426"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/440"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/460"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/479"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/1"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/18"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/32"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/549/47"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/64"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/76"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/89"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/102"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/113"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/124"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/136"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/153"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/164"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/175"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/186"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/549/197"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/208"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/219"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/230"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/241"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/253"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/264"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/275"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/286"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/297"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/308"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/319"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/549/331"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/342"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/353"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/365"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/376"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/387"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/398"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/404"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/405"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/406"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/408"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/410"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/549/411"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/413"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/415"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/416"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/417"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/418"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/419"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/420"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/421"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/422"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/425"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/549/427"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/548/0/539/0"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/135"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/252"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/364"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/412"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/426"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/440"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/460"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/479"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/1"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/0/539/18"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/0"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/548/135/539/135"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/252"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/364"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/412"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/426"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/440"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/460"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/135/539/479"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/252/539/0"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/252/539/135"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/252/539/252"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/252/539/364"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
