import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/81/478/155"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/81/478/270"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/81/478/325"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/97/477/0"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/155"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/270"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/325"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/342"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/363"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/378"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/396"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/416"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/97/477/1"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/20"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/40"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/64"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/81"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/97"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/97/477/109"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/0"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/155"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/270"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/325"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/342"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/109/477/363"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/378"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/396"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/109/477/416"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/122/477/0"), (some "495/163/120/483/155/453"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/453", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/486/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/122/477/155"), (some "495/163/120/483/155/453"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/453", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/486/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/122/477/270"), (some "495/163/120/483/155/453"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/453", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/486/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/122/477/325"), (some "495/163/120/483/155/453"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/453", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/486/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/122/477/342"), (some "495/163/120/483/155/453"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/453", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/486/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/122/477/0"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/122/477/155"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/122/477/270"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/122/477/325"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/122/477/342"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/133/477/155"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/133/477/270/270"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/133/477/325"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/133/477/342"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/133/477/363"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/133/477/378"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/133/477/270/0"), (some "495/162/55/483/155/0/445"), (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/162/55/483/155/0/445", ⟨2025, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/133/477/270/0", "494/160/352/486/133/477/270/155"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/133/477/270/155"), (some "495/162/55/483/155/0/445"), (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/162/55/483/155/0/445", ⟨2025, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/133/477/270/0", "494/160/352/486/133/477/270/155"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/352/486/133/477/0"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/133/477/155"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/133/477/270"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/133/477/325"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/133/477/342"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/133/477/363"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/133/477/378"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/144/477/270"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/144/477/0"), none, (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/144/477/155"), (some "495/161/323/483/155/490"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/144/477/270"), (some "495/161/323/483/155/490"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/144/477/0"), (some "495/161/323/483/270/442"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/144/477/0"), (some "495/161/421/483/155/482"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/144/477/0"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/144/477/155"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/144/477/270"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/156/477/325"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/156/477/342"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/156/477/363"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/156/477/378"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .targetUnresolved, [], 6),
  (⟨none, (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .targetUnresolved, [], 4),
  (⟨none, (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 6),
  (⟨(some "494/160/352/486/171/477/0"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/155"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/270"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 25 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/171/477/325"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/342"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/363"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/378"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/396"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/416"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/1"), (some "495/161/28/483/155/455"), (some ⟨2024, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/28/483/155/455", ⟨2024, 12, 2, by decide +kernel⟩, ⟨["494/160/352/486/156", "494/160/352/486/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 12, 2, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/171/477/0"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/155"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/270"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/325"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/342"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/171/477/363"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/378"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/396"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/416"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/171/477/1"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/0"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/155"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/270"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/325"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/342"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/363"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/378"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
