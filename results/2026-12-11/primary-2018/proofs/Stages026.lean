import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/440/549/47"), (some "557/140/437/498/135/0/529"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/529", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/47"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/64"), (some "557/140/437/498/135/0/531"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/531", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/460/549/0"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/135"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/252"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/364"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/412"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/426"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/440"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/460"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/479"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/1"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/549/18"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/32/0"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/32/135"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/32/252"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/32/364"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/47"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/64"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/76"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/89"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/102"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/113"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/124"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/549/136"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/153"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/164"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/175"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/186"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/197"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/208"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/219"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/230"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/241"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/253"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/264"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/549/275"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/286"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/297"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/308"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/319/0"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/319/252"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/319/364"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/331"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/342"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/353"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/365"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/376"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/549/387"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/398"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/404"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/405"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/406"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/408"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/410"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/411"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/413"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/415"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/549/416"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/0"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/548/0/539/135"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/252"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/364"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/412"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/426"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/440"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/460"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/479"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/1"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/18"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/32"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/47"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/548/0/539/64"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/76"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/89"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/102"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/113"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/124"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/136"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/153"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/164"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/175"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/186"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/197"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/460/548/0/539/208"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/219"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/230"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/241"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/253"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/264"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/275"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/286"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/297"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/308"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/319"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/460/548/0/539/331"), (some "557/140/490/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
