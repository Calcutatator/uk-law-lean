import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/336/486/477/342"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/363"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/378"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/396"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/416"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/1"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/20"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/40"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/64"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/81"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/97"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/109"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/336/486/477/122"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/133"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/144"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/156"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/171"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/182"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/337/487/0"), (some "495/163/314/483/155/433"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/163/314/483/155/433", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["494/160/337/487/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/337/487/0"), (some "494/160/337/487/325/270"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/337/487/155"), (some "495/163/314/483/155/439"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/163/314/483/155/439", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["494/160/337/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/337/487/155"), (some "494/160/337/487/325/270"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/337/487/270"), (some "495/163/314/483/155/442"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/163/314/483/155/442", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["494/160/337/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/337/487/270"), (some "494/160/337/487/325/270"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/337/487/325"), (some "494/160/337/487/325/342"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/337/487/325/342", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/337/487/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/339/487/0"), (some "494/160/339/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/339/487/155/155"), (some "494/160/339/487/270/325"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/339/487/155/270"), (some "494/160/339/487/270/325"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/339/487/270"), (some "494/160/339/487/270/325"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/340/487/0"), (some "495/162/350/483/155/433"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/162/350/483/155/433", ⟨2025, 5, 1, by decide +kernel⟩, ⟨["494/160/340/487/0"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2025, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/340/487/0"), (some "494/160/340/487/270/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/340/487/155"), (some "495/162/350/483/155/439"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/162/350/483/155/439", ⟨2025, 5, 1, by decide +kernel⟩, ⟨["494/160/340/487/155"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2025, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/340/487/155"), (some "494/160/340/487/270/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/340/487/270"), (some "494/160/340/487/270/342"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/340/487/270/342", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/340/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/0"), (some "494/160/343/487/205/325/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/478/0", "494/160/343/487/0", "494/160/343/487/155", "494/160/343/478/155", "494/160/343/487/270", "494/160/343/487/325", "494/160/343/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/155"), (some "494/160/343/487/205/325/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/478/0", "494/160/343/487/0", "494/160/343/487/155", "494/160/343/478/155", "494/160/343/487/270", "494/160/343/487/325", "494/160/343/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/270"), (some "494/160/343/487/205/325/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/478/0", "494/160/343/487/0", "494/160/343/487/155", "494/160/343/478/155", "494/160/343/487/270", "494/160/343/487/325", "494/160/343/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/325"), (some "494/160/343/487/205/325/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/478/0", "494/160/343/487/0", "494/160/343/487/155", "494/160/343/478/155", "494/160/343/487/270", "494/160/343/487/325", "494/160/343/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/342"), (some "494/160/343/487/205/325/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/478/0", "494/160/343/487/0", "494/160/343/487/155", "494/160/343/478/155", "494/160/343/487/270", "494/160/343/487/325", "494/160/343/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/363"), (some "494/160/343/487/205/325/439"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/378"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/396"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/416"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/1"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/20"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/40"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/64"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/81"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/97"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/109"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/122"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/133"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/144"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/156"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/171"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/182"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/193"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/204"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/215"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/226"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/237"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/248"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/259"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/271"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/282"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/293"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/304"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/312"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/316"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/317"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/319"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/322"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/324"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/326"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "494/160/343/487/205/325/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/343/487/328"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/329"), (some "494/160/343/487/205/325/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/329", "494/160/343/487/333", "494/160/343/487/334", "494/160/343/487/336", "494/160/343/487/337", "494/160/343/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/333"), (some "494/160/343/487/205/325/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/329", "494/160/343/487/333", "494/160/343/487/334", "494/160/343/487/336", "494/160/343/487/337", "494/160/343/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/334"), (some "494/160/343/487/205/325/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/329", "494/160/343/487/333", "494/160/343/487/334", "494/160/343/487/336", "494/160/343/487/337", "494/160/343/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/336"), (some "494/160/343/487/205/325/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/329", "494/160/343/487/333", "494/160/343/487/334", "494/160/343/487/336", "494/160/343/487/337", "494/160/343/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/337"), (some "494/160/343/487/205/325/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/329", "494/160/343/487/333", "494/160/343/487/334", "494/160/343/487/336", "494/160/343/487/337", "494/160/343/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/339"), (some "494/160/343/487/205/325/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/329", "494/160/343/487/333", "494/160/343/487/334", "494/160/343/487/336", "494/160/343/487/337", "494/160/343/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/340"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/343"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/345"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/346/155"), (some "494/160/343/487/205/325/451"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/451", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/346/270", "494/160/343/487/346/325", "494/160/343/487/346/342"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/343/487/346/270"), (some "494/160/343/487/205/325/451"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/451", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/346/270", "494/160/343/487/346/325", "494/160/343/487/346/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/346/325"), (some "494/160/343/487/205/325/451"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/451", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/346/270", "494/160/343/487/346/325", "494/160/343/487/346/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/349/0"), (some "494/160/343/487/205/325/453"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/349/270"), (some "494/160/343/487/205/325/453"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/349/325"), (some "494/160/343/487/205/325/453"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/351"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/352"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/353"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/355"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/358"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
