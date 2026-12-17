import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/171/477/372"), (some "495/161/293/483/155/445/459"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/171/477/373"), (some "495/161/293/483/155/445/459"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/171/477/375"), (some "495/161/293/483/155/445/459"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/171/477/377"), (some "495/161/293/483/155/445/459"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/171/477/379"), (some "495/161/293/483/155/445/459"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/171/477/0"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/155"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/270"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/325"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/342"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/363"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/378"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/171/477/396"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/416"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/1"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/20"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/40"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/64"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/81"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/97"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/109"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/122"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/133"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/144"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/171/477/156"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/171"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/182"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/193"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/204"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/215"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/226"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/237"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/248"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/259"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/271"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/282"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/171/477/293"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/304"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/312"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/316"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/317"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/319"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/322"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/324"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/326"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/327"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/328"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/329"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/171/477/333"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/334"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/336"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/337"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/339"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/340"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/343"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/345"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/346"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/349"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/351"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/352"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/171/477/353"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/355"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/358"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/362"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/364"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/365"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/366"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/368"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/369"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/370"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/372"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/373"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/171/477/375"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/377"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/171/477/379"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/182/477/0"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/182/477/155"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/182/477/270"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/182/477/325"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/182/477/342"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/182/477/363"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/182/477/378"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/182/477/396"), (some "494/160/346/487/309/325"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/269/270"), none, (some ⟨2026, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/269/325"), none, (some ⟨2026, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/269/342"), none, (some ⟨2026, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/269/363"), none, (some ⟨2026, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/269/378"), none, (some ⟨2026, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/276/0"), (some "495/162/36/483/155"), (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/276/155"), (some "495/162/36/483/155"), (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/276/325"), (some "495/162/36/483/155"), (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/276/342"), (some "495/162/36/483/155"), (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/276/270"), (some "495/162/36/483/155"), (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/487/0"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/155"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/270"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
