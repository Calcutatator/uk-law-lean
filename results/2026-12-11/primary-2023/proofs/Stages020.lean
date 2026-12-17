import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/363/486/155/477/342"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/155/477/363"), (some "489/161/21/483/155/0"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/363/486/155/477/155"), (some "489/161/21/483/155/155"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/161/21/483/155/155", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["438/160/363/486/155/477/155", "438/160/363/486/155/477/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "438/160/363/486/155/477/325"), (some "489/161/21/483/155/155"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"489/161/21/483/155/155", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["438/160/363/486/155/477/155", "438/160/363/486/155/477/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "438/160/363/486/155/477/0"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/155/477/155"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/155/477/270"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/155/477/325"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/155/477/342"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/363/486/155/477/363"), (some "438/160/363/487/204/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "471/160/0/487/0"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/155"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "471/160/0/487/270"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/325"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/342"), (some "471/160/0/487/1/0"), (some ⟨2023, 5, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/363"), (some "471/160/0/487/1/0"), (some ⟨2023, 5, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/378"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/396"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/416"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/1"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "471/160/0/487/20"), (some "471/160/0/487/1/155"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "493/160/0/487/0"), (some "493/160/0/487/155/155"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"493/160/0/487/155/155", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["493/160/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "493/160/0/487/155"), (some "493/160/0/487/155/155"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"493/160/0/487/155/155", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["493/160/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/155/487/0"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/155/487/155"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/0"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/155"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/270"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/325"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/342"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/363"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/378"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/396"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/416"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/1"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/20"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/270/487/40"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/64"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/81"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/97"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/487/109"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/486/0"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/270/486/155"), none, (some ⟨2023, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/325/487/0"), (some "494/160/325/487/270/270"), (some ⟨2023, 2, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/325/487/270/270", ⟨2023, 2, 28, by decide +kernel⟩, ⟨["494/160/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "494/160/325/487/155"), (some "494/160/325/487/270/270"), (some ⟨2023, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"494/160/325/487/270/270", ⟨2023, 2, 28, by decide +kernel⟩, ⟨["494/160/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "494/160/325/487/270"), (some "494/160/325/487/270/270"), (some ⟨2023, 2, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/325/487/270/270", ⟨2023, 2, 28, by decide +kernel⟩, ⟨["494/160/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "494/160/342/487/0"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/342/487/155"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/342/487/270"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/342/487/325"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/342/487/342"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/342/487/363"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/342/486/0/477/0"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/342/486/0/477/155"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/342/486/155/477/0"), none, (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/270"), (some "495/162/357/483/155/155/433"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/325"), (some "495/162/357/483/155/155/433"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/342"), (some "495/162/357/483/155/155/433"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/363"), (some "495/162/357/483/155/155/433"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/378"), (some "495/162/357/483/155/155/433"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/363/487/396"), (some "495/162/357/483/155/155/433"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/416"), (some "495/162/357/483/155/155/433"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/162/357/483/155/155/439"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/363/487/122"), (some "495/162/357/483/155/155/442"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/162/357/483/155/155/445"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/363/487/144"), (some "495/162/357/483/155/155/448"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/156"), (some "495/162/357/483/155/155/448"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/171"), (some "495/162/357/483/155/155/448"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/182/0"), (some "495/162/357/483/155/155/451"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/182/155"), (some "495/162/357/483/155/155/451"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/193"), (some "495/162/357/483/155/155/453"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/204"), (some "495/162/357/483/155/155/453"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/363/487/226"), (some "495/162/357/483/155/270"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/237"), (some "495/162/357/483/155/270"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/248"), (some "495/162/357/483/155/270"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/259"), (some "495/162/357/483/155/270"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/271"), (some "495/162/357/483/155/270"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/282"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/293"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/304"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/312"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/316"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/317"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/319"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/363/487/322"), (some "495/162/357/483/155/325"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/326"), (some "495/162/357/483/155/342"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/363/487/327"), (some "495/162/357/483/155/342"), (some ⟨2025, 11, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/0"), (some "494/160/396/487/156/155/439"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/155"), (some "494/160/396/487/156/155/439"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/270"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/270"), (some "494/160/396/487/156/155/433"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/325"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/325"), (some "494/160/396/487/156/155/433"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/342"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/342"), (some "494/160/396/487/156"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/363"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
