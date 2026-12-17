import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/40/477/20"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/40/477/40"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/40/477/64"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/40/477/0"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/155"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/270"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/325"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/342"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/363"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/378"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/396"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/416"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/40/477/1"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/20"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/40"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/40/477/64"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/64/477/0"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/64/477/155"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/64/477/270"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/64/477/325"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/64/477/342"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/64/477/0"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/64/477/155"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/64/477/270"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/64/477/325"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/64/477/342"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/0"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/155"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/270"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/325"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/342"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/363"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/378"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/396"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/416"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/1"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/81/477/20"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/40"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/486/81/477/0"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/155"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/270"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/325"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/342"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/363"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/378"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/396"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/416"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/1"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/81/477/20"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/81/477/40"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/0"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/155"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/270"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/325"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/342"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/363"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/378"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/396"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/416"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/1"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/97/477/20"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/40"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/64"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/81"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/97"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/109"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/122"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/133"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/144"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/156"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/171"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/182"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/97/477/193"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/204"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/215"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/97/477/226"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/0"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/155"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/270"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/325"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/342"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/363"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/378"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/396"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/486/109/477/416"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/1"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/20"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/40"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/64"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/81"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/97"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/109"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/122"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/133"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/144"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/486/109/477/156"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
