import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/248/486/342/477/0"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/155"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/270"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/325"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/342"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/363"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/378"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/396"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/416"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/1"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/20"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/40"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/248/486/342/477/64"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/81"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/97"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/109"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/342/477/122"), (some "494/160/248/487/182/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/487/363"), (some "495/161/381/483/155"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/487/270"), (some "495/160/76/483/270/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/487/325"), (some "495/160/76/483/270/439"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/439", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/487/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/487/342/270"), (some "495/160/76/483/270/442"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/442", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/487/342/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/487/396"), (some "495/160/76/483/270/445"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/445", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/487/396"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/0/478/0"), (some "495/160/76/483/155"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/248/486/0/478/155"), (some "495/160/76/483/155"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/248/486/155/477/0"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/155"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/270"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/325"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/342"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/363"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/378"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/396"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/416"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/1"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/248/486/155/477/20"), (some "495/160/76/483/270/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/76/483/270/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/248/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/163/334/483/155/433"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/0/0"), (some "495/163/334/483/270/433"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/163/334/483/270/433", ⟨2027, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/0/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/163/334/483/155/439"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), none, (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/155"), (some "495/163/334/483/270/442"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), none, (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/162/16/483/155/433"), (some ⟨2025, 10, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/162/16/483/325/433"), (some ⟨2025, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/162/16/483/342/433"), (some ⟨2026, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/162/16/483/342/433", ⟨2026, 1, 19, by decide +kernel⟩, ⟨["494/160/259/487/0/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/162/16/483/363/433"), (some ⟨2026, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/162/16/483/378/433"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/162/16/483/378/433", ⟨2026, 4, 6, by decide +kernel⟩, ⟨["494/160/259/487/0/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/162/16/483/416/433"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/162/16/483/416/433", ⟨2027, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/0/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/162/16/483/1/433"), (some ⟨2028, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/155/0"), (some "495/162/16/483/270/433"), (some ⟨2025, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/155/0"), (some "495/162/16/483/396/433"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/162/16/483/155/439"), (some ⟨2025, 10, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "495/162/16/483/325/439"), (some ⟨2025, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "495/162/16/483/342/439"), (some ⟨2026, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/155"), (some "495/162/16/483/342/442/457"), (some ⟨2026, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/155"), (some "495/162/16/483/342/442/458"), (some ⟨2026, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/162/16/483/342/445/457"), (some ⟨2026, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/162/16/483/342/445/458"), (some ⟨2026, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "495/162/16/483/363/439/457"), (some ⟨2026, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "495/162/16/483/363/439/458"), (some ⟨2026, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "495/162/16/483/378/439"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/0/478/155"), (some "495/162/16/483/378/442"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/162/16/483/378/445/457"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/162/16/483/378/445/458"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/162/16/483/378/445/459"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/342"), (some "495/162/16/483/378/448"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "495/162/16/483/416/439"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "495/162/16/483/416/442"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/342"), (some "495/162/16/483/416/445/457"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/342"), (some "495/162/16/483/416/445/458"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/342"), (some "495/162/16/483/1/439"), (some ⟨2028, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/270"), (some "495/162/16/483/270/439"), (some ⟨2025, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/337"), (some "495/162/16/483/396/439/457"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/339"), (some "495/162/16/483/396/439/458"), (some ⟨2026, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/155"), (some "494/160/259/487/405/0/439"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/363"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/378"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/396"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/416"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/1"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/20"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/40"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/64"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/81"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/97"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/109"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/122"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/133"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/144"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/156/270"), (some "494/160/259/487/405/0/442"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/171"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/182"), (some "494/160/259/487/405/155/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/433", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/204"), (some "494/160/259/487/405/0/445"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/445", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/487/204"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
