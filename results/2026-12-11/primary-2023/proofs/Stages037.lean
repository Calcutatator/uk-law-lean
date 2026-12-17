import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/0/478/342"), (some "495/161/415/483/155/448"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/155"), (some "495/161/367/483/155/439"), (some ⟨2024, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/342"), (some "495/161/367/483/155/445"), (some ⟨2024, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/161/367/486"), (some ⟨2024, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/0"), none, (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/226"), (some "495/161/15/483/155/448/458"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/378"), (some "495/161/15/483/270/439/458"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/458", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/378"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/396"), (some "495/161/15/483/270/439/459"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/459", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/396"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/1"), (some "495/161/15/483/270/439/460"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/460", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/237"), (some "495/161/15/483/270/439/461"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/461", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/237"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/20"), (some "495/161/15/483/270/439/497"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/497", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/40"), (some "495/161/15/483/270/439/498"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/498", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/40"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/122"), (some "495/161/15/483/270/439/499"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/499", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/122"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/133"), (some "495/161/15/483/270/439/500"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/270/439/500", ⟨2024, 10, 29, by decide +kernel⟩, ⟨["494/160/259/486/155/477/133"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/333"), (some "495/161/15/483/270/442/457"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/334"), (some "495/161/15/483/270/442/458"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/340"), (some "495/161/15/483/270/442/459"), (some ⟨2024, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/0"), (some "495/161/15/483/325/439/457"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/325/439/457", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/378"), (some "495/161/15/483/325/439/458"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/325/439/458", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/378"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/1"), (some "495/161/15/483/325/439/459"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/325/439/459", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/20"), (some "495/161/15/483/325/439/460"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/325/439/460", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/156"), (some "495/161/15/483/325/439/497"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/15/483/325/439/497", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/156"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2024, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/486/155/477/171"), (some "495/161/15/483/325/439/498"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/15/483/325/439/498", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/171"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2024, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/486/155/477/204"), (some "495/161/15/483/325/439/499"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/15/483/325/439/499", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/204"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2024, 12, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/215"), (some "495/161/15/483/325/439/500"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/325/439/500", ⟨2024, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/215"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/0"), (some "495/161/15/483/342/445/457"), (some ⟨2024, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/122"), (some "495/161/15/483/342/445/458"), (some ⟨2024, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/0"), (some "495/161/15/483/363/439/457"), (some ⟨2025, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/363/439/457", ⟨2025, 3, 31, by decide +kernel⟩, ⟨["494/160/259/486/155/477/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/182"), (some "495/161/15/483/363/439/458"), (some ⟨2025, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/15/483/363/439/458", ⟨2025, 3, 31, by decide +kernel⟩, ⟨["494/160/259/486/155/477/182"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2025, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/486/155/477/237"), (some "495/161/15/483/363/439/459"), (some ⟨2025, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/363/439/459", ⟨2025, 3, 31, by decide +kernel⟩, ⟨["494/160/259/486/155/477/237"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/0"), (some "495/161/15/483/378/439/457"), (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/378/439/457", ⟨2025, 6, 30, by decide +kernel⟩, ⟨["494/160/259/486/155/477/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/133"), (some "495/161/15/483/378/439/458"), (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/378/439/458", ⟨2025, 6, 30, by decide +kernel⟩, ⟨["494/160/259/486/155/477/133"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/0"), (some "495/161/15/483/396/439/457"), (some ⟨2025, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/396/439/457", ⟨2025, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/396"), (some "495/161/15/483/396/439/458"), (some ⟨2025, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/396/439/458", ⟨2025, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/396"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/40"), (some "495/161/15/483/396/439/459"), (some ⟨2025, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/396/439/459", ⟨2025, 12, 1, by decide +kernel⟩, ⟨["494/160/259/486/155/477/40"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/333"), (some "495/161/15/483/416/439/457"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/15/483/416/439/457", ⟨2026, 7, 6, by decide +kernel⟩, ⟨["494/160/259/486/155/477/333"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/334"), (some "495/161/15/483/416/439/458"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/416/439/458", ⟨2026, 7, 6, by decide +kernel⟩, ⟨["494/160/259/486/155/477/334"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/336"), (some "495/161/15/483/416/439/459"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/15/483/416/439/459", ⟨2026, 7, 6, by decide +kernel⟩, ⟨["494/160/259/486/155/477/336"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2026, 7, 6, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/486/155/477/340"), (some "495/161/15/483/416/439/460"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/15/483/416/439/460", ⟨2026, 7, 6, by decide +kernel⟩, ⟨["494/160/259/486/155/477/340"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/155/477/343"), (some "495/161/15/483/416/439/497"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/15/483/416/439/497", ⟨2026, 7, 6, by decide +kernel⟩, ⟨["494/160/259/486/155/477/343"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2026, 7, 6, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/486/378/477/0"), (some "495/161/216/483/270/439"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/0"), (some "495/161/216/483/325/439"), (some ⟨2025, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/216/483/325/439", ⟨2025, 1, 1, by decide +kernel⟩, ⟨["494/160/259/486/378/477/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/271/487/333"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/333"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/334"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/334"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/336"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/336"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/487/337"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/337"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/339"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/339"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/340"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/340"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/343"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/343"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/345"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/345"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/346"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/346"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/487/349"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/349"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/351"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/351"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/352"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/352"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/353"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/353"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/355"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/355"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/358"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/358"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/487/362"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/362"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/364"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/364"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/365"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/365"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/366"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/366"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/368"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/368"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/369"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/369"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/487/370"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/370"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/372"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/372"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/373"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/373"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/375"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/375"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/377"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/377"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/487/379"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/487/379"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
