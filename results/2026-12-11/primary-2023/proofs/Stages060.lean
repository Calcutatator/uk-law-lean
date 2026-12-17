import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/0/477/1"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/20"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/40"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/64"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/81"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/97"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/109"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/122"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/133"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/144"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/156"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/171"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/0/477/182"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/193"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/204"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/215"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/226"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/237"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/248"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/259"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/271"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/282"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/293"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/304"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/0/477/312"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/316"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/317"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/319"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/322"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/324"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/326"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/327"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/328"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/329"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/333"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/334"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/0/477/336"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/337"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/339"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/340"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/343"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/0/477/345"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/155/477/0"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/155/477/155"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/155/477/270"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/155/477/325"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/155/477/342"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/0"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/270/477/155"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/270"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/325"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/342"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/363"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/378"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/396"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/416"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/1"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/20"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/40"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/64"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/270/477/81"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/97"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/109"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/122"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/133"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/144"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/156"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/171"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/182"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/193"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/204"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/215"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/270/477/226"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/237"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/270/477/248"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/325/477/0"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/155"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/270"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/325"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/342"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/363"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/378"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/396"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/416"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/325/477/1"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/20"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/40"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/64"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/81"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/97"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/325/477/109"), (some "494/160/343/487/205/325/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/343/487/205/325/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/343/487/328", "494/160/343/486/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/486/342/477/0"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/486/342/477/155"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/486/342/477/270"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/486/342/477/325"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/486/363/477/0"), (some "494/160/343/487/205/325/455"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
