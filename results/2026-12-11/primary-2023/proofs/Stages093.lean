import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/172"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/173"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/174"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/175"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/176"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/177"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/178"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/179"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/181"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/183"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/184"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/188"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/342/477/0"), (some "495/161/421/483/155/476"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/476", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/486/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/342/477/155"), (some "495/161/421/483/155/476"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/476", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/486/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/342/477/270"), (some "495/161/421/483/155/476"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/476", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/486/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/342/477/325"), (some "495/161/421/483/155/476"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/476", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/486/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/342/477/0"), (some "494/160/352/487/221/155/482"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/342/477/155"), (some "494/160/352/487/221/155/482"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/342/477/270"), (some "494/160/352/487/221/155/482"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/342/477/325"), (some "494/160/352/487/221/155/482"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/0"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/155"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/270"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/325"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/363/477/342"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/363"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/378"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/396"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/416"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/1"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/20"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/40"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/64"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/81"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/363/477/97"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/378"), (some "495/163/121/483/155"), (some ⟨2026, 3, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/378"), (some "495/163/121/483/270/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/378"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/0"), (some "495/163/121/483/270/451/457"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/155"), (some "495/163/121/483/270/451/457"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/270"), (some "495/163/121/483/270/451/457"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/325"), (some "495/163/121/483/270/451/457"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/342"), (some "495/163/121/483/270/451/457"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/363"), (some "495/163/121/483/270/451/457"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/163/121/483/270/451/458"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/378/270/433/457"), (some "495/163/121/483/270/451/458"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/396"), (some "495/163/121/483/270/451/459"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/416"), (some "495/163/121/483/270/451/459"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/396/477/20"), (some "495/163/121/483/270/451/460"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/40"), (some "495/163/121/483/270/451/460"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/64"), (some "495/163/121/483/270/451/460"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/204"), (some "495/163/121/483/270/451/461"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/97"), (some "495/163/121/483/270/451/497"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/109"), (some "495/163/121/483/270/451/497"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/122"), (some "495/163/121/483/270/451/497"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/133"), (some "495/163/121/483/270/451/497"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/144"), (some "495/163/121/483/270/451/497"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/156"), (some "495/163/121/483/270/451/497"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/171"), (some "495/163/121/483/270/451/498"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/182"), (some "495/163/121/483/270/451/499"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/396/477/193/0"), (some "495/163/121/483/270/451/500"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/193/155"), (some "495/163/121/483/270/451/500"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/193/325"), (some "495/163/121/483/270/451/500"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/193/270"), (some "495/163/121/483/270/451/500"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/193/342"), (some "495/163/121/483/270/451/500"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/215"), (some "495/163/121/483/270/451/505"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/226"), (some "495/163/121/483/270/451/506"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/237"), (some "495/163/121/483/270/451/506"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/248"), (some "495/163/121/483/270/451/506"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/259"), (some "495/163/121/483/270/451/506"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/271"), (some "495/163/121/483/270/451/506"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/282"), (some "495/163/121/483/270/451/506"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/396/477/293"), (some "495/163/121/483/270/451/506"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/319"), (some "495/163/121/483/270/451/507"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/322"), (some "495/163/121/483/270/451/507"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/324/0"), (some "495/163/121/483/270/451/508"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/324/155"), (some "495/163/121/483/270/451/508"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/324/270"), (some "495/163/121/483/270/451/508"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/324/325"), (some "495/163/121/483/270/451/508"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/324/342"), (some "495/163/121/483/270/451/508"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/396/477/324/363"), (some "495/163/121/483/270/451/508"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/163/121/483/270/451/509"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "494/160/352/486/396/477/0"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/155"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/396/477/270"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/325"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/342"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/363"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/378"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/396"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/416"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/1"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/20"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/40"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/64"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/396/477/81"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
