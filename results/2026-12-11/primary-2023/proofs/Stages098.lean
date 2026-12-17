import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/155/477/270"), (some "495/161/236/483/155/519"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/236/483/155/519", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/345", "494/160/353/486/155"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/155/477/325"), (some "495/161/236/483/155/519"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/236/483/155/519", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/345", "494/160/353/486/155"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/155/477/363"), (some "495/161/236/483/155/519"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/236/483/155/519", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/345", "494/160/353/486/155"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/155/477/133"), (some "495/161/236/483/155/519"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/236/483/155/519", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/345", "494/160/353/486/155"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/270/477/0"), (some "495/161/236/483/155/547"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/547", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/424", "494/160/353/486/270"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/270/477/155"), (some "495/161/236/483/155/547"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/547", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/424", "494/160/353/486/270"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/270/477/270"), (some "495/161/236/483/155/547"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/547", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/424", "494/160/353/486/270"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/270/477/325"), (some "495/161/236/483/155/547"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/547", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/424", "494/160/353/486/270"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/270/477/342"), (some "495/161/236/483/155/547"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/547", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/424", "494/160/353/486/270"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/270/477/363"), (some "495/161/236/483/155/547"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/547", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/424", "494/160/353/486/270"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/396/477/0"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/155"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/396/477/270"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/325"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/342"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/363"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/378"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/396"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/416"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/1"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/20"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/40"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/64"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/81"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/396/477/97"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/109"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/122"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/133"), (some "495/161/236/483/325/433"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/0"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/155"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/270"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/325"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/342"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/363"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/378"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/396"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/416/477/416"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/1"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/20"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/40"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/64"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/81"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/97"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/109"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/122"), (some "495/161/236/483/325/439/457"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/0"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/155"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/270"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/416/477/325"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/342"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/363"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/378"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/396"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/416"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/1"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/20"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/40"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/64"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/81"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/97"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/416/477/109"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/122"), (some "495/161/236/483/325/439/458"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/0"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/1/477/155"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/1/477/270"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/1/477/325"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/1/477/342"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/1/477/363"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/1/477/378"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/1/477/396"), (some "495/161/236/483/325/442"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/325/442", ⟨2024, 4, 26, by decide +kernel⟩, ⟨["494/160/353/487/135", "494/160/353/486/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/149"), (some "495/162/383/483/155/433"), (some ⟨2025, 6, 18, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/150"), (some "495/162/383/483/155/439"), (some ⟨2025, 6, 18, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/487/134"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/487/154"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/157"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/158"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/159"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/164"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/165"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/166"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/167"), (some "495/161/23/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/0"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/155"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/270"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/416/477/325"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/342"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/363"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/378"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/396"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/416"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/1"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/20"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/40"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/64"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/81"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/486/416/477/97"), (some "495/161/23/483/155"), (some ⟨2024, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/23/483/155", ⟨2024, 11, 7, by decide +kernel⟩, ⟨["494/160/353/487/134", "494/160/353/486/416"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
