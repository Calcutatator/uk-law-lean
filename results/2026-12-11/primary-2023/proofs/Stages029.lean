import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/363/477/282"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/293"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/304"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/312"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/316"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/317"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/319"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/322"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/324"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/326"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/327"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/328"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/363/477/329"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/333"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/334"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/336"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/337"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/363/477/339"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/155"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/363"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/378/477/378"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/396"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/416"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/1"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/20"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/40"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/64"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/0"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/155"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/270"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/325"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/342"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/396/477/363"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/378"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/396"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/396/477/416"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/0"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/155"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/270"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/325"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/342"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/363"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/378"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/396"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/416/477/416"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/1"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/20"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/40"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/64"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/81"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/97"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/416/477/109"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/1/477/0"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/155"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/270"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/325"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/1/477/342"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/363"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/378"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/396"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/416"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/1"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/20"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/40"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/64"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/81"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/97"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/109"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/1/477/122"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/133"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/144"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/156"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/1/477/171"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/155"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/363"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/378"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/396"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/416"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/1"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/20"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/40"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/64"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/81"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/97"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/109"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/122"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/133"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/144"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
