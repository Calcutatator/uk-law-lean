import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/293/486/133/477/0"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/155"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/270"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/325"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/342"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/363"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/378"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/396"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/416"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/1"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/293/486/133/477/20"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/304/487/0"), (some "495/161/332/483/155"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/332/483/155", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["494/160/304/487/0"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 6, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/304/487/0"), (some "494/160/304/487/155/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/304/487/155"), (some "494/160/304/487/155/270"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/304/487/155/270", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/304/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/312/487/0"), (some "494/160/312/487/342/155"), (some ⟨2024, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/312/487/342/155", ⟨2024, 1, 20, by decide +kernel⟩, ⟨["494/160/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/312/487/155"), (some "494/160/312/487/342/155"), (some ⟨2024, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/312/487/342/155", ⟨2024, 1, 20, by decide +kernel⟩, ⟨["494/160/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/312/487/270"), (some "494/160/312/487/342/155"), (some ⟨2024, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/312/487/342/155", ⟨2024, 1, 20, by decide +kernel⟩, ⟨["494/160/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/312/487/325"), (some "494/160/312/487/342/155"), (some ⟨2024, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/312/487/342/155", ⟨2024, 1, 20, by decide +kernel⟩, ⟨["494/160/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/312/487/342"), (some "494/160/312/487/342/155"), (some ⟨2024, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/312/487/342/155", ⟨2024, 1, 20, by decide +kernel⟩, ⟨["494/160/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/316/487/0"), (some "494/160/316/487/363/155"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/316/487/363/155", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/316/487/0", "494/160/316/487/363"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/316/487/155"), (some "494/160/316/487/363/325"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/316/487/270"), (some "494/160/316/487/363/325"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/316/487/325/0"), (some "494/160/316/487/363/325"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/316/487/325/155"), (some "494/160/316/487/363/325"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/316/487/325/270"), (some "494/160/316/487/363/325"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/316/487/325/325"), (some "494/160/316/487/363/325"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/316/487/325/342"), (some "494/160/316/487/363/270"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/316/487/363/270", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/316/487/325/342", "494/160/316/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/316/487/342"), (some "494/160/316/487/363/270"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/316/487/363/270", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/316/487/325/342", "494/160/316/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/316/487/363"), (some "494/160/316/487/363/155"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/316/487/363/155", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/316/487/0", "494/160/316/487/363"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/317/487/0"), (some "495/160/4/483/155/433"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/0"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/155"), (some "495/160/4/483/155/439"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/155"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/270"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/270/0"), (some "495/161/331/483/155/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/270/270"), (some "495/161/331/483/155/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/487/270/0"), (some "495/160/4/483/155/442/457"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/270/155"), (some "495/161/331/483/155/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/270/270"), (some "495/160/4/483/155/442/458/434"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/160/4/483/155/442/458/440"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/317/487/325"), (some "495/161/331/483/155/439"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/325"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/342"), (some "495/160/4/483/155/445"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/342"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/363"), (some "495/160/4/483/155/448"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/363"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/378"), (some "495/160/4/483/155/451"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/378"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/487/396"), (some "495/161/331/483/155/442"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/396"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/416"), (some "495/160/4/483/155/453"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/416"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/1"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "495/161/331/483/155/445"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/317/487/20"), (some "494/160/317/487/336/0/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/317/487/336/0/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/317/487/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/317/487/40"), (some "495/161/331/483/155/448"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/40"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/64"), (some "495/161/331/483/155/451"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/64"), (some "495/160/4/483/155/455"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/64"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/487/81"), (some "495/161/331/483/155/453"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/81"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/97"), (some "495/161/331/483/155/455"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/97"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/109"), (some "495/161/331/483/155/457"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/109"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/122"), (some "495/161/331/483/155/462"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/122"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/133"), (some "495/161/331/483/155/464"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/133"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/144"), (some "495/161/331/483/155/466"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/144"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/487/156"), (some "495/161/331/483/155/468"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/156"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/171"), (some "495/160/4/483/155/457"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/171"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/182"), (some "495/160/4/483/155/462"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/182"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/193"), (some "495/160/4/483/155/464"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/193"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/204"), (some "495/160/4/483/155/466"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/204"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/215"), (some "494/160/317/487/336/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/317/487/336/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/317/487/215", "494/160/317/487/326", "494/160/317/487/327"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/317/487/226"), (some "495/161/331/483/155/470"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/487/226"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/237"), (some "495/160/4/483/155/468"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/237"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/248"), (some "495/161/331/483/155/474"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/248"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/259"), (some "495/161/331/483/155/476"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/259"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/271"), (some "495/161/331/483/155/480"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/487/271"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/487/282"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "495/161/331/483/155/482"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/317/487/293"), (some "495/161/331/483/155/485"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
