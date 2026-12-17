import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/342/486/477/122"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/133"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/144"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/156"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/342/486/477/171"), (some "438/160/342/487/171/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/0"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/0"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/155"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/155"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/270"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/270"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/325"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/487/325"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/342"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/342"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/363"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/363"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/378"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/378"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/396"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/396"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/416"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/416"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/1"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/487/1"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/20"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/20"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/40"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/40"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/64"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/64"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/81"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/81"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/97"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/97"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/109"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/487/109"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/122"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/122"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/133"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/133"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/144"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/144"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/156"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/156"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/487/171"), (some "438/160/363/487/204/0"), (some ⟨2023, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/182"), (some "438/160/363/487/204/0"), (some ⟨2023, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/193"), (some "438/160/363/487/204/0"), (some ⟨2023, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/487/204"), (some "438/160/363/487/204/0"), (some ⟨2023, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/487/215"), (some "438/160/363/487/204/0"), (some ⟨2023, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/0"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/155"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/270"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/325"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/342"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/363"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/378"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/396"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/416"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/1"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/486/0/477/20"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/40"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/64"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/81"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/97"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/109"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/122"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/133"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/144"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/156"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/171"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/0/477/182"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/486/0/477/0"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/155"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/270"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/325"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/342"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/363"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/378"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/396"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/416"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/1"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/20"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/40"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/486/0/477/64"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/81"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/97"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/109"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/122"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/133"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/144"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/156"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/171"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/0/477/182"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/155/477/0"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/155/477/270"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
