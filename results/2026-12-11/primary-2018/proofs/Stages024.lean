import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/549/468"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/469"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/470"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/471"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/472"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/480"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/482"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/484"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/485"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/487"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/488"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/489"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/549/490"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/549/491"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/0"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/135"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/252"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/364"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/412"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/426"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/440"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/460"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/479"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/1"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/0/539/18"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/32"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/47"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/64"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/76"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/89"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/102"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/113"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/124"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/136"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/153"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/164"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/0/539/175"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/186"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/197"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/208"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/219"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/230"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/241"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/0/539/253"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/135/539/0"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/135/539/135"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/135/539/252"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/135/539/364"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/135/539/412"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/135/539/426"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/135/539/440"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/0"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/135"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/252"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/364"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/412"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/426"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/440"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/460"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/479"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/252/539/1"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/18"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/32"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/47"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/64"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/76"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/89"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/102"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/113"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/124"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/136"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/153"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/252/539/164"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/175"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/186"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/197"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/208"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/219"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/230"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/241"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/253"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/264"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/275"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/286"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/252/539/297"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/308"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/319"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/331"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/342"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/353"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/365"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/376"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/387"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/398"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/404"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/405"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
