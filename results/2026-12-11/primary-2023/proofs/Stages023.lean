import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/487/20"), (some "495/160/398/483/155/439"), (some ⟨2023, 8, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/0"), (some "495/162/348/483/155/451/457"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/155/0"), (some "495/162/348/483/155/451/458"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/155/155"), (some "495/162/348/483/155/451/459"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/155/325"), (some "495/162/348/483/155/451/460"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/270"), (some "495/162/348/483/155/451/497"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/325"), (some "495/162/348/483/155/451/498"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/396"), (some "495/162/348/483/155/451/499"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/1"), (some "495/162/348/483/155/451/500"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/81"), (some "495/162/348/483/155/453"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/97"), (some "495/162/348/483/155/453"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/109"), (some "495/162/348/483/155/453"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/486/477/122"), (some "495/162/348/483/155/453"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/133"), (some "495/162/348/483/155/455"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/0"), (some "495/160/398/483/155/442"), (some ⟨2023, 8, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/40"), (some "495/160/398/483/155/445"), (some ⟨2023, 8, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/398/483/155/445", ⟨2023, 8, 14, by decide +kernel⟩, ⟨["494/160/109/486/477/40"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 8, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/122/487/0"), (some "494/160/122/487/270/155"), (some ⟨2023, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/122/487/270/155", ⟨2023, 7, 24, by decide +kernel⟩, ⟨["494/160/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/122/487/155"), (some "494/160/122/487/270/155"), (some ⟨2023, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/122/487/270/155", ⟨2023, 7, 24, by decide +kernel⟩, ⟨["494/160/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/122/487/270"), (some "494/160/122/487/270/155"), (some ⟨2023, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/122/487/270/155", ⟨2023, 7, 24, by decide +kernel⟩, ⟨["494/160/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/133/487/0"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/487/155"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/487/270"), (some "494/160/133/487/270/325"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/133/487/270/325", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/133/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/133/486/477/0"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/155"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/133/486/477/270"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/325"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/342"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/363"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/378"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/396"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/416"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/1"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/20"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/40"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/64"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/81"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/133/486/477/97"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/109"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/122"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/486/477/133"), (some "494/160/133/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/133/487/0"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/487/155"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/0"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/155"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/270"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/325"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/342"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/363"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/133/486/477/378"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/396"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/416"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/1"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/20"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/40"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/64"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/81"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/97"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/109"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/122"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/133/486/477/133"), (some "495/160/61/483/155"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/144/487/0"), (some "494/160/144/487/155/155"), (some ⟨2023, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/144/487/155/155", ⟨2023, 7, 24, by decide +kernel⟩, ⟨["494/160/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/144/487/155"), (some "494/160/144/487/155/155"), (some ⟨2023, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/144/487/155/155", ⟨2023, 7, 24, by decide +kernel⟩, ⟨["494/160/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/156/487/0"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/487/155"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/487/270"), (some "494/160/156/487/270/325"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/156/487/270/325", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/156/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/156/486/477/0"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/155"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/270"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/325"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/342"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/363"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/378"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/396"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/416"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/1"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/20"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/40"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/64"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/81"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/97"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/109"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/122"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/133"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/144"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/156"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/171"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/182"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/193"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/204"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/215"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/226"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/237"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/248"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/259"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/271"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/282"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
