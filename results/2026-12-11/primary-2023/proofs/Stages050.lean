import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/270/477/133/433"), (some "495/161/331/483/155/515"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/133/439"), (some "495/161/331/483/155/515"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/133/442"), (some "495/161/331/483/155/515"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/133/445"), (some "495/161/331/483/155/515"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/144"), (some "495/161/331/483/155/515"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/156"), (some "495/161/331/483/155/515"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/0"), (some "495/160/4/483/155/502/457"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/133/448"), (some "495/160/4/483/155/502/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/270/477/0"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/155"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/270"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/325"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/270/477/342"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/363"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/378"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/396"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/416"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/1"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/20"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/40"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/64"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/81"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/97"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/109"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/270/477/122"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/133"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/144"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/270/477/156"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/0"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/155"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/270"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/325"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/342"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/363"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/378"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/396"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/325/477/416"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/1"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/20"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/40"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/64"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/81"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/97"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/109"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/122"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/133"), (some "495/160/4/483/155/505"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/325/477/0"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/155"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/325/477/270"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/325"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/342"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/363"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/378"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/396"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/416"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/1"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/20"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/40"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/64"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/81"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/325/477/97"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/109"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/122"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/325/477/133"), (some "494/160/317/487/336/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/317/486/342/477/0"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/64"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/81"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/97"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/109/433"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/171"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/182"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/193/442"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/342/477/226"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/312"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/317"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/319"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/324"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/326"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/329/433"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/329/439"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/336"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/337/439"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/337/442"), (some "495/161/331/483/155/517"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/0"), (some "495/160/4/483/155/515/457"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/317/486/342/477/155"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/270"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/325"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/342"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/363"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/378"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/396"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/416"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/1"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/20"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/40"), (some "495/160/4/483/155/515/458"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/317/486/342/477/109/439"), (some "495/160/4/483/155/515/459"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
