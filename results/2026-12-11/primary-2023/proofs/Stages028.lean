import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/248"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/259"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/271"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/282"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/293"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/304"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/312"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/316"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/317"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/319"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/322"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/324"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/326"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/327"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/328"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/329"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/333"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/334"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/336"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/337"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/339"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/340"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/343"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/346"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/349"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/351"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/352"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/353"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/355"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/358"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/362"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/364"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/365"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/366"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/368"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/369"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/370"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/372"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/373"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/375"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/377"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/379"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/380"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/384"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/155"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/325/477/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/363"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/378"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/396"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/325/477/416"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/155"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/363"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/342/477/378"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/396"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/416"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/1"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/20"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/342/477/40"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/0"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/155"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/270"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/325"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/342"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/363"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/363/477/378"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/396"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/416"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/1"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/20"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/40"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/64"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/81"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/97"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/109"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/122"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/133"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/363/477/144"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/156"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/171"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/182"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/193"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/204"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/215"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/226"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/237"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/248"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/259"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/271"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
