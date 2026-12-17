import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/326/487/270"), (some "494/160/326/487/270/325"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/326/487/270/325", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/326/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/326/487/0"), (some "495/163/341/483/155/0"), (some ⟨2026, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/326/487/0"), (some "495/163/341/483/155/155"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/326/487/155"), (some "495/163/341/483/155/0"), (some ⟨2026, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/326/487/155"), (some "495/163/341/483/155/155"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/0"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/378"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/487/396"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/416"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/1"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/20"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/40"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/64"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/81"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/97"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/109"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/122"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/133"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/144"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/487/156"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/171"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/182"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/193"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/204"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/215"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/226"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/237"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/248"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/259"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/271"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/282"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/487/293"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/304"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/312"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/316"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/317"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/319"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/322"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/324"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/326"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/327"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/328"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/329"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/487/333"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/334"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/336"), (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "494/160/327/487/368/155/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/327/487/337/342"), (some "494/160/327/487/368/0/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/439", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/487/337/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/339"), (some "494/160/327/487/368/270"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/270", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/327/478/270", "494/160/327/487/322", "494/160/327/487/324", "494/160/327/487/326", "494/160/327/487/327", "494/160/327/487/328", "494/160/327/487/329", "494/160/327/487/333", "494/160/327/487/334", "494/160/327/487/336", "494/160/327/487/337", "494/160/327/487/339"], ["494/160/327/487/329", "494/160/327/487/336", "494/160/327/487/337"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/327/487/340"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/343"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/345"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/346"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/349"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/351"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/487/352"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/353"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/355"), (some "494/160/327/487/368/325"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/487/358/0"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/487/358/155"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/358/270"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/358/325"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/358/342"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/358/363"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/358/378"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/358/396"), (some "494/160/327/487/368/155/439"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/487/362"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/487/364"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/487/365"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/487/366"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/487/368"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/487/369"), (some "494/160/327/487/368/0/433"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/327/487/368/0/433", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/327/478/0", "494/160/327/487/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/0"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/155"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/270"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/325"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/342"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/363"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/378"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/0/477/396"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/416"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/1"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/20"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/40"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/64"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/81"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/109"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/122"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/133"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/144"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/327/486/0/477/156"), (some "494/160/327/487/368/325"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
