import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/0/477/171"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/182"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/378"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/396"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/416"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/1"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/155/477/20"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/40"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/64"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/155/477/81"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/270/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/270/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/270/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/270/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/270/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/270/477/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/270/477/378"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/325/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/378"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/396"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/416"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/1"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/325/477/20"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/342/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/342/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/342/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/342/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/342/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/342/477/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/378"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/396"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/363/477/416"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/1"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/20"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/40"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/363/477/64"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/378/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/378/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/378/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/396/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/396/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/396/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/396/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/396/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/416/477/0"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/416/477/155"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/416/477/270"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/416/477/325"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/1/477/0"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/1/477/155"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/20/477/0"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/486/20/477/155"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/486/20/477/270"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/486/40/477/0"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/486/40/477/155"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/40/477/270"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/486/40/477/325"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/40"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/64"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/81"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/97"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/109"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/122"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/64/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/378"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/396"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/416"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/1"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/64/477/20"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "495/160/63/483/155/433"), (some ⟨2023, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/63/483/155/433", ⟨2023, 12, 1, by decide +kernel⟩, ⟨["494/160/327/487/155/0", "494/160/327/487/155/155", "494/160/327/487/155/270", "494/160/327/487/155/20", "494/160/327/487/155/40", "494/160/327/487/155/81", "494/160/327/486/0"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "494/160/327/487/270"), (some "495/160/63/483/155/439"), (some ⟨2023, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/63/483/155/439", ⟨2023, 12, 1, by decide +kernel⟩, ⟨["494/160/327/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/325/0"), (some "495/160/63/483/155/442"), (some ⟨2023, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/63/483/155/442", ⟨2023, 12, 1, by decide +kernel⟩, ⟨["494/160/327/487/325/0", "494/160/327/487/325/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/325/155"), (some "495/160/63/483/155/442"), (some ⟨2023, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/63/483/155/442", ⟨2023, 12, 1, by decide +kernel⟩, ⟨["494/160/327/487/325/0", "494/160/327/487/325/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/363/325"), (some "495/160/63/483/155/457"), (some ⟨2023, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/63/483/155/457", ⟨2023, 12, 1, by decide +kernel⟩, ⟨["494/160/327/486/155/477/0", "494/160/327/486/155/477/81", "494/160/327/487/363/325"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
