import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/385"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/387"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/388"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/389"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/390"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/392"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/394"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/397"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/399/0"), (some "494/160/346/487/309/155/433/460"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/399/155"), (some "494/160/346/487/309/155/433/460"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/399/270"), (some "494/160/346/487/309/155/433/460"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/399/0"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/399/155"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/399/270"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/399/325"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/400"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/402"), (some "494/160/346/487/309/155/433/497"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/402"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/403"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/404"), (some "494/160/346/487/309/155/433/498"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/404"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/405"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/407"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/410"), (some "494/160/346/487/309/270/433/498"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/410"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/413"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/417"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/419"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/421"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/422"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/424"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/425"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/427"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/428"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/429"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/431"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/2"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/6"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/7"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/8"), (some "495/161/293/483/155/433/457"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/8"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/9"), (some "495/161/293/483/155/433/458"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/9"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/10"), (some "495/161/293/483/155/433/459"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/10"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/12"), (some "495/161/293/483/155/433/460"), (some ⟨2024, 1, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/12"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/14"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/17"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/18"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/21"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/24"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/26"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/27"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/29"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/32"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/33"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/35"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/37"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/39"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/41"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/44"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/45"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/49"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/50"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/53"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/54"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/57"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/59"), (some "494/160/346/487/309/270/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/62"), (some "494/160/346/487/309/155/439"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/439", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/62"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/65"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/66"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/68"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/70"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/72"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/73"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/75"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/77"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/78"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/80"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/82"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/84"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/87"), (some "494/160/346/487/309/270/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/89"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/90"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/91"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/92"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/93"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/95"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/96"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/98"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/99"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/100"), (some "494/160/346/487/309/155/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/101"), (some "494/160/346/487/309/270/445"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/445", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/487/101"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/102"), (some "494/160/346/487/309/155/445"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/445", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/102"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/104"), (some "494/160/346/487/309/270/448"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270/448", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/487/104"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
