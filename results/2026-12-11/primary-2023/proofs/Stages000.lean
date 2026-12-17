import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/339"), (some "437/160/0/487/339/0"), (some ⟨2023, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/0/487/0"), (some "503/160/395/436/155/433"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/433", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/0"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/155"), (some "503/160/395/436/155/439"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/439", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/155"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/270"), (some "503/160/395/436/155/442"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/442", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/270"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/325"), (some "503/160/395/436/155/445"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/445", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/325"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/342"), (some "503/160/395/436/155/448"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/448", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/342"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/363"), (some "503/160/395/436/155/451"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/451", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/363"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/363"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/378"), (some "503/160/395/436/155/453"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/453", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/378"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/396"), (some "503/160/395/436/155/455"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/455", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/396"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/396"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/416"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/416/0"), (some "503/162/311/436/325/433"), (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/325/433", ⟨2025, 6, 30, by decide +kernel⟩, ⟨["437/160/0/487/416/0", "437/160/0/487/416/155", "437/160/0/487/416/270", "437/160/0/487/416/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/416/155"), (some "503/162/311/436/325/433"), (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/325/433", ⟨2025, 6, 30, by decide +kernel⟩, ⟨["437/160/0/487/416/0", "437/160/0/487/416/155", "437/160/0/487/416/270", "437/160/0/487/416/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/416/270"), (some "503/162/311/436/325/433"), (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/325/433", ⟨2025, 6, 30, by decide +kernel⟩, ⟨["437/160/0/487/416/0", "437/160/0/487/416/155", "437/160/0/487/416/270", "437/160/0/487/416/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/416/325"), (some "503/162/311/436/325/433"), (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/325/433", ⟨2025, 6, 30, by decide +kernel⟩, ⟨["437/160/0/487/416/0", "437/160/0/487/416/155", "437/160/0/487/416/270", "437/160/0/487/416/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/416/342"), (some "503/162/311/436/155/433"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/433", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/416/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/1"), (some "503/162/311/436/325/439"), (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/325/439", ⟨2025, 6, 30, by decide +kernel⟩, ⟨["437/160/0/487/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 6, 30, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/1"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/20"), (some "503/160/395/436/155/457"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/457", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/20"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/40"), (some "503/160/395/436/155/462"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/462", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/40"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/64"), (some "503/160/395/436/155/464"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/464", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/64"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/81"), (some "503/160/395/436/155/466"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/466", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/81"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/81"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/97"), (some "503/160/395/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/270/433", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["437/160/0/487/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/97"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/109"), (some "503/160/395/436/270/439"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/270/439", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["437/160/0/487/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 1, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/109"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/122"), (some "503/161/313/436/155/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/313/436/155/433", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["437/160/0/487/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/122"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/133"), (some "503/160/395/436/270/442"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/270/442", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["437/160/0/487/133"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/133"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/144"), (some "503/161/313/436/155/439"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/313/436/155/439", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["437/160/0/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/144"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/156"), (some "503/160/395/436/270/445"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/270/445", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["437/160/0/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/156"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/171"), (some "503/162/311/436/155/439"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/439", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/171"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/182"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/182/0"), (some "503/162/311/436/155/442"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/442", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/182/0", "437/160/0/487/182/270", "437/160/0/487/182/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/182/270"), (some "503/162/311/436/155/442"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/442", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/182/0", "437/160/0/487/182/270", "437/160/0/487/182/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/182/325"), (some "503/162/311/436/155/442"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/442", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/182/0", "437/160/0/487/182/270", "437/160/0/487/182/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/182/155"), (some "503/162/74/436/155/433"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/433", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/182/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/193"), (some "503/162/311/436/155/445"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/445", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/193"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/204"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/204/0"), (some "503/162/74/436/155/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/439", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/204/0", "437/160/0/487/204/155", "437/160/0/487/204/270", "437/160/0/487/204/325", "437/160/0/487/204/342", "437/160/0/487/204/363", "437/160/0/487/204/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/204/155"), (some "503/162/74/436/155/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/439", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/204/0", "437/160/0/487/204/155", "437/160/0/487/204/270", "437/160/0/487/204/325", "437/160/0/487/204/342", "437/160/0/487/204/363", "437/160/0/487/204/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/204/270"), (some "503/162/74/436/155/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/439", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/204/0", "437/160/0/487/204/155", "437/160/0/487/204/270", "437/160/0/487/204/325", "437/160/0/487/204/342", "437/160/0/487/204/363", "437/160/0/487/204/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/204/325"), (some "503/162/74/436/155/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/439", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/204/0", "437/160/0/487/204/155", "437/160/0/487/204/270", "437/160/0/487/204/325", "437/160/0/487/204/342", "437/160/0/487/204/363", "437/160/0/487/204/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/204/342"), (some "503/162/74/436/155/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/439", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/204/0", "437/160/0/487/204/155", "437/160/0/487/204/270", "437/160/0/487/204/325", "437/160/0/487/204/342", "437/160/0/487/204/363", "437/160/0/487/204/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/204/363"), (some "503/162/74/436/155/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/439", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/204/0", "437/160/0/487/204/155", "437/160/0/487/204/270", "437/160/0/487/204/325", "437/160/0/487/204/342", "437/160/0/487/204/363", "437/160/0/487/204/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/204/378"), (some "503/162/74/436/155/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/439", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/204/0", "437/160/0/487/204/155", "437/160/0/487/204/270", "437/160/0/487/204/325", "437/160/0/487/204/342", "437/160/0/487/204/363", "437/160/0/487/204/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/204/396"), (some "503/162/311/436/155/448"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/448", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/204/396"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/215"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/215/0"), (some "503/162/74/436/155/442"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/442", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/215/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/215/155"), (some "503/162/311/436/155/451"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/451", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/215/155", "437/160/0/487/215/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/215/270"), (some "503/162/311/436/155/451"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/451", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/215/155", "437/160/0/487/215/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/226"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/226/0"), (some "503/162/74/436/155/445"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/445", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/226/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/226/155"), (some "503/162/311/436/155/453"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/453", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/226/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/237"), (some "503/162/311/436/155/455"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/455", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/237"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/248"), (some "503/162/74/436/155/448"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/448", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/248"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/248"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/259"), (some "503/162/74/436/155/451"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/451", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/259"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/259"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/271"), (some "503/162/74/436/155/453"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/453", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/271"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/271"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/282"), (some "503/162/74/436/155/455"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/455", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/282"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/282"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/293"), (some "503/162/311/436/155/457"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/457", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/293"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/304"), (some "503/162/311/436/155/462"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/462", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/304"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/304"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/312"), (some "503/162/74/436/155/457"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/457", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/312"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/316"), (some "503/162/74/436/155/462"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/462", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/316"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/317"), (some "503/162/74/436/155/464"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/464", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/317"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/317"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/319"), (some "503/162/74/436/155/466"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/466", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/319"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/322"), (some "503/162/74/436/155/468"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/468", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/322"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/324"), (some "503/162/74/436/270/433"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/0/487/324"), (some "503/162/311/436/270/433"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/162/311/436/270/433", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/324"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
