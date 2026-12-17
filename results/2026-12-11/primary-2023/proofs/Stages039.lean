import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/363/477/396"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/363/477/416"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/363/477/1"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/363/477/20"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/363/477/40"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/363/477/0"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/155"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/270"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/325"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/342"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/363"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/378"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/363/477/396"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/416"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/1"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/20"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/363/477/40"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/378"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/378"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/396"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/396"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/416/478/0"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/416/478/155"), (some "495/160/411/483/155/0/433"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/416/478/0"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/416/478/155"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/1/477/0"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/155"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/270"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/325"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/342"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/363"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/378"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/396"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/416"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/1"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/20"), (some "495/160/411/483/155/0/448"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/1/477/0"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/155"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/270"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/325"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/342"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/363"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/378"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/396"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/416"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/1"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/1/477/20"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/20/477/0"), (some "495/160/411/483/155/0/451"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/20/477/155"), (some "495/160/411/483/155/0/451"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/20/477/0"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/20/477/155"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/271/486/40/477/0"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/155"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/270"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/325"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/342"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/363"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/378"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/396"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/416"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/40/477/1"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/20"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/40"), (some "495/160/411/483/155/0/455"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/0"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/155"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/270"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/325"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/342"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/363"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/378"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/396"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/416"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/40/477/1"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/20"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/40/477/40"), (some "494/160/271/487/41/0/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/0"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/155"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/270"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/325"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/342"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/363"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/378"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/396"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/416"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/271/486/64/477/1"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/20"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/40"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/64"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/81"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/97"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/109"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/122"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/133"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/144"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/156"), (some "495/160/411/483/155/0/462"), (some ⟨2023, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/271/486/64/477/0"), (some "494/160/271/487/41/155"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
