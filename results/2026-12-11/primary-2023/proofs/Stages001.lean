import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/324"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/326"), (some "503/162/74/436/155/470"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/0/487/326"), (some "503/162/311/436/270/439"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/162/311/436/270/439", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/326"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "437/160/0/487/326"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/327"), (some "503/162/74/436/155/474"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/474", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/487/327"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/327"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/328"), (some "503/162/74/436/270/439"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/270/439", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["437/160/0/487/328"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/328"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/329"), (some "503/162/311/436/155/464"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/464", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/329"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/333"), (some "503/162/311/436/155/466"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/466", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/333"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/333"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/487/334"), (some "503/162/311/436/155/468"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/468", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/487/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/334"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/336"), (some "503/160/395/436/155/468"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/468", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/336"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/336"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/337"), (some "503/160/395/436/155/470"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/470", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/337"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/337"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/487/340"), (some "503/160/395/436/155/474"), (some ⟨2023, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/395/436/155/474", ⟨2023, 7, 29, by decide +kernel⟩, ⟨["437/160/0/487/340"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/487/340"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/0"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/155"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/270"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/325"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/486/0/477/342"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/363"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/378"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/396"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/416"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/1"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/20"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/40"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/64"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/81"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/97"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/109"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/486/0/477/122"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/133"), (some "503/162/311/436/155/470"), (some ⟨2025, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/162/311/436/155/470", ⟨2025, 3, 21, by decide +kernel⟩, ⟨["437/160/0/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/0/477/0"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/155"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/270"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/325"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/342"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/363"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/378"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/396"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/416"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/1"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/486/0/477/20"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/40"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/64"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/81"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/97"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/109"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/122"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/0/477/133"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/155/477/0"), (some "503/162/74/436/155/476"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/476", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/155/477/155"), (some "503/162/74/436/155/476"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/476", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/155/477/270"), (some "503/162/74/436/155/476"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/476", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1),
  (⟨(some "437/160/0/486/155/477/325"), (some "503/162/74/436/155/476"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"503/162/74/436/155/476", ⟨2026, 3, 25, by decide +kernel⟩, ⟨["437/160/0/486/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 3, 25, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/0/486/155/477/0"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/155/477/155"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/155/477/270"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/0/486/155/477/325"), (some "437/160/0/487/339/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/155/487/0"), (some "503/160/31/436/155/433"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/433", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/155"), (some "503/160/31/436/155/439"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/439", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/342"), (some "503/160/31/436/155/442"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/442", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/363"), (some "503/160/31/436/155/445"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/445", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/363"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/378"), (some "503/160/31/436/155/448"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/448", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/396"), (some "503/160/31/436/155/451"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/451", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/396"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/416"), (some "503/160/31/436/155/453"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/453", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/416"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/1"), (some "503/160/31/436/155/455"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/455", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/155/487/20"), (some "503/160/31/436/155/457"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/457", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/40"), (some "503/160/31/436/155/462"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/462", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/64"), (some "503/160/31/436/155/464"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/464", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/81"), (some "503/160/31/436/155/466"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/466", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/81"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/97"), (some "503/160/31/436/155/468"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/468", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/109"), (some "503/160/31/436/155/470"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/470", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/133"), (some "503/160/31/436/155/474"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/474", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/133"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/144"), (some "503/160/31/436/155/476"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/476", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/156"), (some "503/160/31/436/155/480"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/480", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/486/477/0"), (some "503/160/31/436/155/482"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/155/486/477/155"), (some "503/160/31/436/155/485"), (some ⟨2023, 10, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/31/436/155/485", ⟨2023, 10, 30, by decide +kernel⟩, ⟨["437/160/155/486/477/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 30, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/270"), (some "437/160/155/487/182/0"), (some ⟨2023, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/155/487/182/0", ⟨2023, 6, 7, by decide +kernel⟩, ⟨["437/160/155/487/182", "437/160/155/487/270", "437/160/155/487/325", "437/160/155/487/122", "437/160/155/487/171", "437/160/155/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 7, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/155/487/325"), (some "437/160/155/487/182/0"), (some ⟨2023, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/155/487/182/0", ⟨2023, 6, 7, by decide +kernel⟩, ⟨["437/160/155/487/182", "437/160/155/487/270", "437/160/155/487/325", "437/160/155/487/122", "437/160/155/487/171", "437/160/155/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/122"), (some "437/160/155/487/182/0"), (some ⟨2023, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/155/487/182/0", ⟨2023, 6, 7, by decide +kernel⟩, ⟨["437/160/155/487/182", "437/160/155/487/270", "437/160/155/487/325", "437/160/155/487/122", "437/160/155/487/171", "437/160/155/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/171"), (some "437/160/155/487/182/0"), (some ⟨2023, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/155/487/182/0", ⟨2023, 6, 7, by decide +kernel⟩, ⟨["437/160/155/487/182", "437/160/155/487/270", "437/160/155/487/325", "437/160/155/487/122", "437/160/155/487/171", "437/160/155/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/182"), (some "437/160/155/487/182/0"), (some ⟨2023, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/155/487/182/0", ⟨2023, 6, 7, by decide +kernel⟩, ⟨["437/160/155/487/182", "437/160/155/487/270", "437/160/155/487/325", "437/160/155/487/122", "437/160/155/487/171", "437/160/155/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/193"), (some "437/160/155/487/182/0"), (some ⟨2023, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/155/487/182/0", ⟨2023, 6, 7, by decide +kernel⟩, ⟨["437/160/155/487/182", "437/160/155/487/270", "437/160/155/487/325", "437/160/155/487/122", "437/160/155/487/171", "437/160/155/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "437/160/155/487/0"), (some "437/160/155/487/182/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/155/487/155"), (some "437/160/155/487/182/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/155/487/342"), (some "437/160/155/487/182/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/155/487/363"), (some "437/160/155/487/182/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/155/487/378"), (some "437/160/155/487/182/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/155/487/396"), (some "437/160/155/487/182/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/155/487/416"), (some "437/160/155/487/182/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
