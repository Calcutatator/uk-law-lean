import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/97/487/416"), (some "495/161/11/483/155"), (some ⟨2024, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/11/483/155", ⟨2024, 10, 31, by decide +kernel⟩, ⟨["494/160/97/487/416"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/1"), (some "495/160/86/483/155/433"), (some ⟨2023, 12, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/86/483/155/433", ⟨2023, 12, 20, by decide +kernel⟩, ⟨["494/160/97/487/1"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 12, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/20"), (some "495/160/86/483/155/439"), (some ⟨2023, 12, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/86/483/155/439", ⟨2023, 12, 20, by decide +kernel⟩, ⟨["494/160/97/487/20"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 12, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/40"), (some "495/160/86/483/155/442"), (some ⟨2023, 12, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/86/483/155/442", ⟨2023, 12, 20, by decide +kernel⟩, ⟨["494/160/97/487/40"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 12, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/64"), (some "495/160/86/483/155/445"), (some ⟨2023, 12, 20, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/97/487/81"), (some "495/160/86/483/155/448"), (some ⟨2023, 12, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/86/483/155/448", ⟨2023, 12, 20, by decide +kernel⟩, ⟨["494/160/97/487/81"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 12, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/156"), (some "495/161/338/483/155/433"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/433", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/156"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/171"), (some "495/161/338/483/155/439"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/439", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/171"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/182"), (some "495/161/338/483/155/442"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/442", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/182"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/193"), (some "495/161/338/483/155/445"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/445", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/193"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/204"), (some "495/161/338/483/155/448"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/448", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/204"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/215"), (some "495/161/338/483/155/451"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/451", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/215"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/97/487/226"), (some "495/161/338/483/155/453"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/453", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/226"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/237"), (some "495/161/338/483/155/455"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/455", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/237"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/248"), (some "495/161/338/483/155/457"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/457", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/248"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/259"), (some "495/161/338/483/155/462"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/462", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/259"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/271"), (some "495/160/60/483/155/433"), (some ⟨2023, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/60/483/155/433", ⟨2023, 12, 1, by decide +kernel⟩, ⟨["494/160/97/487/271"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/282"), (some "495/160/60/483/155/439"), (some ⟨2023, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/60/483/155/439", ⟨2023, 12, 1, by decide +kernel⟩, ⟨["494/160/97/487/282"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/293"), (some "495/161/338/483/155/464"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/464", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/293"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/97/487/304"), (some "495/161/338/483/155/466"), (some ⟨2024, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/338/483/155/466", ⟨2024, 4, 5, by decide +kernel⟩, ⟨["494/160/97/487/304"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "494/160/109/487/363"), (some "495/163/371/483/270"), (some ⟨2027, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/396"), (some "495/163/371/483/155/155"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/20"), (some "495/163/371/483/155/270"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/0"), (some "495/163/371/483/155/325/433"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/486/477/342"), (some "495/163/371/483/155/325/439"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/363"), (some "495/163/371/483/155/325/439"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/163/371/483/155/325/442"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "495/163/371/483/155/325/445"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/144"), (some "495/163/371/483/155/325/448"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/0"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/155"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/270"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/325"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/342"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/363"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/378"), (some "494/160/109/487/64/0/433"), (some ⟨2023, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/487/396"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/416"), (some "494/160/109/487/64/0/439"), (some ⟨2023, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/1"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/20"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/40"), (some "494/160/109/487/64/0/442"), (some ⟨2023, 5, 11, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/109/487/64/0/442", ⟨2023, 5, 11, by decide +kernel⟩, ⟨["494/160/109/487/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "494/160/109/487/64"), (some "494/160/109/487/64/0/445"), (some ⟨2023, 5, 11, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/109/487/64/0/445", ⟨2023, 5, 11, by decide +kernel⟩, ⟨["494/160/109/487/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "494/160/109/487/81"), (some "494/160/109/487/64/0/448"), (some ⟨2023, 5, 11, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/109/487/64/0/448", ⟨2023, 5, 11, by decide +kernel⟩, ⟨["494/160/109/487/81"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "494/160/109/486/477/20"), (some "494/160/109/487/64/0/451"), (some ⟨2023, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/109/487/64/0/451", ⟨2023, 5, 11, by decide +kernel⟩, ⟨["494/160/109/486/477/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "494/160/109/486/477/416"), (some "494/160/109/487/64/155"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/109/487/64/155", ⟨2023, 7, 11, by decide +kernel⟩, ⟨["494/160/109/486/477/416"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 11, by decide +kernel⟩], 1),
  (⟨(some "494/160/109/486/477/0"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/155"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/270"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/486/477/325"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/342"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/363"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/378"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/396"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/1"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/40"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/64"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/81"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/97"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/109"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/122"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/486/477/133"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/486/477/144"), (some "494/160/109/487/64/270"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/109/487/0"), (some "495/161/354/483/155/433"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/155"), (some "495/161/354/483/155/439"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/270"), (some "495/161/354/483/155/442"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/325"), (some "495/161/354/483/155/445"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/342"), (some "495/161/354/483/155/448"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/363"), (some "495/161/354/483/270/433"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/378"), (some "495/161/354/483/155/451"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/396"), (some "495/161/354/483/155/453"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/416"), (some "495/161/354/483/270/439"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/20"), (some "495/161/354/483/155/455"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/487/20"), (some "495/161/354/483/270/442"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/0"), (some "495/161/354/483/155/457"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/155"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/325"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/342"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/363"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/378"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/396"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/1"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/64"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/81"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/97"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/109/486/477/109"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/122"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/133"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/144"), (some "495/161/354/483/155/462"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/0"), (some "495/161/354/483/270/445"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/486/477/270"), (some "495/161/354/483/270/445"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/0"), (some "495/162/348/483/155/433"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/155"), (some "495/162/348/483/155/439"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/270"), (some "495/162/348/483/155/442"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/342"), (some "495/162/348/483/155/445"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/109/487/1"), (some "495/160/398/483/155/433"), (some ⟨2023, 8, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/160/398/483/155/433", ⟨2023, 8, 14, by decide +kernel⟩, ⟨["494/160/109/487/1"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 8, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/109/487/20"), (some "495/162/348/483/155/448"), (some ⟨2025, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
