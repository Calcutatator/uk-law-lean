import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/333"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/334"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/336"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/337"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/339"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/340"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/343"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/345"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/346"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/349"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/351"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/352"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/353"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/355"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/358"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/362"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/364"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/365"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/366"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/368"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/369"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/370"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/372"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/373"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/375"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/377"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/379"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/380"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/384"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/385"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/387"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/388"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/389"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/390"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/392"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/394"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/397"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/399"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/400"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/402"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/403"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/404"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/405"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/407"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/410"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/413"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/417"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/419"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/421"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/422"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/424"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/425"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/427"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/428"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/429"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/431"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/2"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/6"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/7"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/8"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/9"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/10"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/12"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/14"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/17"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/18"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/21"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/24"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/26"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/27"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/29"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/32"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/33"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/35"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/41"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/325/487/0"), (some "489/162/346/483/155/433"), (some ⟨2025, 5, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/162/346/483/155/433", ⟨2025, 5, 14, by decide +kernel⟩, ⟨["438/160/325/487/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 5, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/0"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/155"), (some "489/162/346/483/155/439"), (some ⟨2025, 5, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/162/346/483/155/439", ⟨2025, 5, 14, by decide +kernel⟩, ⟨["438/160/325/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 5, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/155"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/270"), (some "489/162/346/483/155/442"), (some ⟨2025, 5, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/162/346/483/155/442", ⟨2025, 5, 14, by decide +kernel⟩, ⟨["438/160/325/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 5, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/270"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/325"), (some "489/162/346/483/155/445"), (some ⟨2025, 5, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/162/346/483/155/445", ⟨2025, 5, 14, by decide +kernel⟩, ⟨["438/160/325/487/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 5, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/325"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/342"), (some "489/161/91/483/155/155"), (some ⟨2024, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/161/91/483/155/155", ⟨2024, 7, 1, by decide +kernel⟩, ⟨["438/160/325/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 7, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/325/487/342"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/363"), (some "438/160/325/487/133/0"), (some ⟨2023, 8, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/325/487/133/0", ⟨2023, 8, 2, by decide +kernel⟩, ⟨["438/160/325/487/133", "438/160/325/487/363", "438/160/325/487/378", "438/160/325/487/97", "438/160/325/487/109", "438/160/325/487/122", "438/160/325/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 2, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/378"), (some "438/160/325/487/133/0"), (some ⟨2023, 8, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/325/487/133/0", ⟨2023, 8, 2, by decide +kernel⟩, ⟨["438/160/325/487/133", "438/160/325/487/363", "438/160/325/487/378", "438/160/325/487/97", "438/160/325/487/109", "438/160/325/487/122", "438/160/325/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 2, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/396"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/416"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/1"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/20"), (some "489/161/91/483/155/0"), (some ⟨2024, 5, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/161/91/483/155/0", ⟨2024, 5, 26, by decide +kernel⟩, ⟨["438/160/325/487/20", "438/160/325/487/81"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/20"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/40"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/64"), (some "489/163/204/483/155"), (some ⟨2026, 2, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/163/204/483/155", ⟨2026, 2, 9, by decide +kernel⟩, ⟨["438/160/325/487/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/64"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/81"), (some "489/161/91/483/155/0"), (some ⟨2024, 5, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/161/91/483/155/0", ⟨2024, 5, 26, by decide +kernel⟩, ⟨["438/160/325/487/20", "438/160/325/487/81"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 26, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
