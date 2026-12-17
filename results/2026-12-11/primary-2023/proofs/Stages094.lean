import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/396/477/97"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/109"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/122"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/133"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/144"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/156"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/171"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/182"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/193"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/204"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/215"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/226"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/396/477/237"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/248"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/259"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/271"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/282"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/293"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/304"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/312"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/316"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/317"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/319"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/322"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/396/477/324"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/326"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/416/477/0/363"), (some "495/161/421/483/155/480"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/416/477/0/378"), (some "495/161/421/483/155/480"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/416/477/0/396"), (some "495/161/421/483/155/480"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/416/477/0/416"), (some "495/161/421/483/155/480"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/416/477/0/1"), (some "495/161/421/483/155/480"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/416/477/0"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/416/477/155"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/416/477/270"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/416/477/325"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/1/477/0"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/1/477/155"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/270"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/325"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/342"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/363"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/378"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/396"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/416"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/1"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/20"), (some "495/162/330/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/0"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/155"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/1/477/270"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/325"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/342"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/363"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/378"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/396"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/416"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/1"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/1/477/20"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/0"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/155"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/270"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/20/477/325"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/342"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/363"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/378"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/396"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/416"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/1"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/20"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/40"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/64"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/81"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/20/477/97"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/40/477/0"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/40/477/155"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/40/477/270"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/40/477/325"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/40/477/342"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/40/477/363"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/40/477/378"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/64/477/0"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/64/477/155"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/64/477/270"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/64/477/325"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/64/477/342"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/64/477/363"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/64/477/378"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/64/477/396"), (some "495/161/323/483/155/485"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/323/483/155/485", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/64/477/0"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/64/477/155"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/64/477/270"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/64/477/325"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/64/477/342"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/64/477/363"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/64/477/378"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/64/477/396"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/81/478/0"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
