import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/325/487/81"), (some "438/160/325/487/133/155"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/325/487/97"), (some "438/160/325/487/133/0"), (some ⟨2023, 8, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/325/487/133/0", ⟨2023, 8, 2, by decide +kernel⟩, ⟨["438/160/325/487/133", "438/160/325/487/363", "438/160/325/487/378", "438/160/325/487/97", "438/160/325/487/109", "438/160/325/487/122", "438/160/325/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 2, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/109"), (some "438/160/325/487/133/0"), (some ⟨2023, 8, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/325/487/133/0", ⟨2023, 8, 2, by decide +kernel⟩, ⟨["438/160/325/487/133", "438/160/325/487/363", "438/160/325/487/378", "438/160/325/487/97", "438/160/325/487/109", "438/160/325/487/122", "438/160/325/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 2, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/122"), (some "438/160/325/487/133/0"), (some ⟨2023, 8, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/325/487/133/0", ⟨2023, 8, 2, by decide +kernel⟩, ⟨["438/160/325/487/133", "438/160/325/487/363", "438/160/325/487/378", "438/160/325/487/97", "438/160/325/487/109", "438/160/325/487/122", "438/160/325/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 2, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/133"), (some "438/160/325/487/133/0"), (some ⟨2023, 8, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/325/487/133/0", ⟨2023, 8, 2, by decide +kernel⟩, ⟨["438/160/325/487/133", "438/160/325/487/363", "438/160/325/487/378", "438/160/325/487/97", "438/160/325/487/109", "438/160/325/487/122", "438/160/325/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 2, by decide +kernel⟩], 1),
  (⟨(some "438/160/325/487/144"), (some "438/160/325/487/133/0"), (some ⟨2023, 8, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/325/487/133/0", ⟨2023, 8, 2, by decide +kernel⟩, ⟨["438/160/325/487/133", "438/160/325/487/363", "438/160/325/487/378", "438/160/325/487/97", "438/160/325/487/109", "438/160/325/487/122", "438/160/325/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 2, by decide +kernel⟩], 1),
  (⟨(some "438/160/342/487/270"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/325"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/325"), none, (some ⟨2025, 8, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/342"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/342"), none, (some ⟨2025, 8, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/363"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/487/363"), none, (some ⟨2025, 8, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/64/0"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/64/155"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/64/270"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/0"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/0"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/155"), (some "489/163/429/483/155/433"), (some ⟨2026, 3, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"489/163/429/483/155/433", ⟨2026, 3, 5, by decide +kernel⟩, ⟨["438/160/342/487/155"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "438/160/342/487/155"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/270"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/325"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/342"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/363"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/487/363/0"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/363/342"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/363/0"), none, (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/363/363"), none, (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/378"), none, (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/378"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/396"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/396"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/416"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/416"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/1"), (some "489/163/429/483/155/439"), (some ⟨2026, 3, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/163/429/483/155/439", ⟨2026, 3, 5, by decide +kernel⟩, ⟨["438/160/342/487/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 5, by decide +kernel⟩], 1),
  (⟨(some "438/160/342/487/1"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/487/20"), (some "489/163/429/483/155/442"), (some ⟨2026, 3, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/163/429/483/155/442", ⟨2026, 3, 5, by decide +kernel⟩, ⟨["438/160/342/487/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 5, by decide +kernel⟩], 1),
  (⟨(some "438/160/342/487/20"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/40"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/40"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/64"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/64/0"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/64/155"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/81"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/81"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/97"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/97"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/109"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/487/109"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/122"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/122"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/133"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/133"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/144"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/144"), none, (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/487/144"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/487/156"), (some "438/160/342/487/171/0"), (some ⟨2023, 8, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/342/487/171/0", ⟨2023, 8, 10, by decide +kernel⟩, ⟨["438/160/342/487/171", "438/160/342/487/156", "438/160/342/487/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "438/160/342/487/171"), (some "438/160/342/487/171/0"), (some ⟨2023, 8, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/342/487/171/0", ⟨2023, 8, 10, by decide +kernel⟩, ⟨["438/160/342/487/171", "438/160/342/487/156", "438/160/342/487/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "438/160/342/487/182"), (some "438/160/342/487/171/0"), (some ⟨2023, 8, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/342/487/171/0", ⟨2023, 8, 10, by decide +kernel⟩, ⟨["438/160/342/487/171", "438/160/342/487/156", "438/160/342/487/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "438/160/342/486/477/155"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/486/477/270"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/325"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/342"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/363"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/378"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/396"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/416"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/1"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/20"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/40"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/64"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/81"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/486/477/97"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/109"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/122"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/133"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/144"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/156"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/171"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/0"), none, (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/342/486/477/0"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/155"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/270"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/325"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/486/477/342"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/363"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/378"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/396"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/416"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/1"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/20"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/40"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/64"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/81"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/97"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/109"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
