import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/396/487/363"), (some "494/160/396/487/156/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/378"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/378"), (some "494/160/396/487/156/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/396"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/396"), (some "494/160/396/487/156/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/416"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/416"), (some "494/160/396/487/156/155/433"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/1"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/1"), (some "494/160/396/487/156/155/433"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/20"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/20"), (some "494/160/396/487/156/155/433"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/40"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/396/487/40"), (some "494/160/396/487/156/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/64"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/64"), (some "494/160/396/487/156/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/81"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/81"), (some "494/160/396/487/156/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/97"), (some "495/161/5/483/155"), (some ⟨2024, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/97"), (some "494/160/396/487/156/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/396/487/109"), (some "494/160/396/487/156/155/439"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/122"), (some "494/160/396/487/156/155/439"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/133"), (some "494/160/396/487/156/155/439"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/144"), (some "494/160/396/487/156/155/439"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/396/487/156"), (some "494/160/396/487/156/155/439"), (some ⟨2023, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/1/487/0"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/155"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/270"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/325"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/342"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/363"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/378"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/396"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/416"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/1"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/1/487/20"), (some "494/160/1/487/20/155"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/1/487/20/155", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["494/160/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "494/160/20/487/0"), (some "494/160/20/487/270/155"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/20/487/270/155", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/20/487/155"), (some "494/160/20/487/270/155"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/20/487/270/155", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/20/487/270"), (some "494/160/20/487/270/155"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/20/487/270/155", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/40/487/0"), (some "494/160/40/487/270/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/40/487/155"), (some "494/160/40/487/270/325"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/40/487/270"), (some "494/160/40/487/270/270"), (some ⟨2023, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/40/487/270/270", ⟨2023, 5, 2, by decide +kernel⟩, ⟨["494/160/40/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/40/487/0"), (some "495/160/30/483/396"), (some ⟨2024, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/30/483/396", ⟨2024, 5, 2, by decide +kernel⟩, ⟨["494/160/40/487/0", "494/160/40/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/40/487/155"), (some "495/160/30/483/396"), (some ⟨2024, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/30/483/396", ⟨2024, 5, 2, by decide +kernel⟩, ⟨["494/160/40/487/0", "494/160/40/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/64/487/0"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/155"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/270"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/325"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/342"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/64/487/363"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/378"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/396"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/416"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/1"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/20"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/40"), (some "494/160/64/487/81/155"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/64/487/64"), (some "494/160/64/487/81/0"), (some ⟨2023, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/64/487/81/0", ⟨2023, 5, 2, by decide +kernel⟩, ⟨["494/160/64/487/81", "494/160/64/487/64", "494/160/64/487/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/64/487/81"), (some "494/160/64/487/81/0"), (some ⟨2023, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/64/487/81/0", ⟨2023, 5, 2, by decide +kernel⟩, ⟨["494/160/64/487/81", "494/160/64/487/64", "494/160/64/487/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/64/487/97"), (some "494/160/64/487/81/0"), (some ⟨2023, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/64/487/81/0", ⟨2023, 5, 2, by decide +kernel⟩, ⟨["494/160/64/487/81", "494/160/64/487/64", "494/160/64/487/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/64/487/0"), (some "495/161/401/483/270/433"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/0"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/64/487/155"), (some "495/161/401/483/270/439"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/155"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/270"), (some "495/161/401/483/270/442"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/270"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/325"), (some "495/161/401/483/270/445"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/325"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/342"), (some "495/161/401/483/270/448"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/342"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/363"), (some "495/161/401/483/270/451"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/363"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/378"), (some "495/161/401/483/270/453"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/378"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/64/487/396"), (some "495/161/401/483/270/455"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/396"), (some "495/160/409/483/270/433"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/416"), (some "495/160/409/483/270/439"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/160/409/483/270/439", ⟨2023, 7, 31, by decide +kernel⟩, ⟨["494/160/64/487/416"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2023, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/64/487/1"), (some "495/161/401/483/270/462"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/1"), (some "495/160/409/483/270/442"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/20"), (some "495/161/401/483/270/464"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/20"), (some "495/160/409/483/270/442"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/40"), (some "495/161/401/483/270/466"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/64/487/40"), (some "495/160/409/483/270/442"), (some ⟨2023, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/81/487/0/155"), (some "472/160/184/436/155"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"472/160/184/436/155", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/81/487/0/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/81/487/0"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/81/487/155"), (some "494/160/81/487/155/363"), (some ⟨2023, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/81/487/155/363", ⟨2023, 5, 2, by decide +kernel⟩, ⟨["494/160/81/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 2, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/81/487/0/0"), (some "495/160/85/483/155"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/85/483/155", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/81/487/0/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/270"), (some "495/160/386/483/155/433"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/386/483/155/433", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/97/487/270"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/325"), (some "495/160/386/483/155/439"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/386/483/155/439", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/97/487/325"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/342"), (some "495/160/386/483/155/442"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/386/483/155/442", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/97/487/342"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/363"), (some "495/160/386/483/155/445"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/386/483/155/445", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/97/487/363"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/122"), (some "495/160/386/483/155/448"), (some ⟨2023, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/386/483/155/448", ⟨2023, 7, 2, by decide +kernel⟩, ⟨["494/160/97/487/122"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 7, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/0"), (some "495/160/344/483/155/433"), (some ⟨2023, 5, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/97/487/155"), (some "495/160/344/483/155/439"), (some ⟨2023, 5, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/97/487/378"), (some "495/160/344/483/155/442"), (some ⟨2023, 5, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/97/487/396"), (some "495/160/344/483/155/445"), (some ⟨2023, 5, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/97/487/97"), (some "495/160/344/483/155/448"), (some ⟨2023, 5, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/97/487/312"), (some "495/160/344/483/155/451"), (some ⟨2023, 5, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
