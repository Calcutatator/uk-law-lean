import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/342/477/0"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/155"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/270"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/325"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/342"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/363"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/378"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/396"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/416"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/1"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/20"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/342/477/40"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/378/477/0"), (some "495/160/79/483/416/0/445/457"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/416/0/445/457", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/486/378/477/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/155"), (some "495/160/79/483/416/0/445/458"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/79/483/416/0/445/458", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/486/378/477/155"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/259/486/378/477/396"), (some "495/160/79/483/416/0/445/459"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/416/0/445/459", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/486/378/477/396"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/378"), (some "495/160/79/483/20/442"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/20/442", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["494/160/259/486/378/477/378"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/270"), (some "495/160/79/483/40/445"), (some ⟨2025, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/40/445", ⟨2025, 1, 1, by decide +kernel⟩, ⟨["494/160/259/486/378/477/270"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/378/477/0"), (some "495/160/391/483/325/444/457"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/155"), (some "495/160/391/483/325/444/458"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/270"), (some "495/160/391/483/325/444/459"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/325"), (some "495/160/391/483/325/444/460"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/342"), (some "495/160/391/483/325/444/460"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/363"), (some "495/160/391/483/325/444/460"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/378"), (some "495/160/391/483/325/444/497"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/378/477/416"), (some "495/160/391/483/325/444/498"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/1"), (some "495/160/391/483/325/444/498"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/20"), (some "495/160/391/483/325/444/498"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/40"), (some "495/160/391/483/325/444/498"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/378/477/64"), (some "495/160/391/483/325/444/498"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/0"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/155"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 2),
  (⟨(some "494/160/259/486/20/477/325"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/342"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/363"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/378"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/396"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/416"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/1"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/20"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/40"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/81"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/97"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/122"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/133"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/144"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/171"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/0"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/182/155"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/270"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/325"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/342"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/363"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/378"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/396"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/182/416"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/193"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/204"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/215/0"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/215/325"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/215/363"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/215/378"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/226"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/237"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/248"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/259"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/271"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/282"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/293/0"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/293/155"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/304"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/312"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/316"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/317"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/319"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/322"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/324"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/326"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/327"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/328"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/329"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/333"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/334"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/336"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/337"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/339"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/340"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/343"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/345"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/346"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/349"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/351"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/352"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/353"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/355"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/20/477/358"), (some "495/160/79/483/396/439"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
