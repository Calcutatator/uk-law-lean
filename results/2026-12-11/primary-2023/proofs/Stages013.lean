import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/487/271"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/282"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/282"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/293"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/293"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/304"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/304"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/312"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/312"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/316"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/316"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/317"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/487/319"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/322"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/324"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/326"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/327"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/328"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/329"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/333"), (some "437/160/325/487/353/0/433"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/334"), (some "437/160/325/487/353/155/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/325/487/353/155/445", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/478/342", "437/160/325/487/334", "437/160/325/487/336", "437/160/325/487/337", "437/160/325/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/336"), (some "437/160/325/487/353/155/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/325/487/353/155/445", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/478/342", "437/160/325/487/334", "437/160/325/487/336", "437/160/325/487/337", "437/160/325/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/337"), (some "437/160/325/487/353/155/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/325/487/353/155/445", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/478/342", "437/160/325/487/334", "437/160/325/487/336", "437/160/325/487/337", "437/160/325/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/339"), (some "437/160/325/487/353/155/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"437/160/325/487/353/155/445", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/478/342", "437/160/325/487/334", "437/160/325/487/336", "437/160/325/487/337", "437/160/325/487/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/487/340"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/343"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/345"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/346"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/349"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/351"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/352/0"), (some "437/160/325/487/353/270"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/353"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/355"), (some "437/160/325/487/353/0/439"), (some ⟨2023, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/486/0/477/0"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/155"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/270"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/486/0/477/325"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/342"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/363"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/378"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/396"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/416"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/1"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/0/477/20"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨none, none, (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "437/160/325/486/155/477/155"), (some "437/160/325/487/353/270/442"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/486/155/477/270"), (some "437/160/325/487/353/270/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/486/155/477/325"), (some "437/160/325/487/353/270/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/486/155/477/342"), (some "437/160/325/487/353/270/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/486/155/477/363"), (some "437/160/325/487/353/270/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/486/270/477/0"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/155"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/270"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/325"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/342"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/363"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/378"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/396"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/416"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/1"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/486/270/477/20"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/40"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/64"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/81"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/97"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/109"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/122"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/486/270/477/133"), (some "437/160/325/487/353/325"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/325/487/171"), (some "503/160/19/436/155/433"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/433", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/487/171", "437/160/325/487/182", "437/160/325/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/182"), (some "503/160/19/436/155/433"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/433", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/487/171", "437/160/325/487/182", "437/160/325/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/193"), (some "503/160/19/436/155/433"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/433", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/487/171", "437/160/325/487/182", "437/160/325/487/193"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/204"), (some "503/161/393/436/155"), (some ⟨2024, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/393/436/155", ⟨2024, 7, 15, by decide +kernel⟩, ⟨["437/160/325/487/204"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 7, 15, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/487/215"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/226"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/237"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/248"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/259"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/271"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/282"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/293"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/304"), (some "503/160/19/436/155/439"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/312"), (some "503/160/19/436/155/442"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/442", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/487/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/316"), (some "503/160/19/436/155/445"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/445", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/487/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/487/317"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/325/487/319"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/322"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/324"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/326"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/327"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/328"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/329"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/333"), (some "503/160/19/436/270/433"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/325/487/352"), (some "503/160/19/436/155/448"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"503/160/19/436/155/448", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/487/352"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/325/486/0/477/0"), (some "503/160/19/436/155/451"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/451", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/486/0/477/155"), (some "503/160/19/436/155/451"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/451", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1),
  (⟨(some "437/160/325/486/0/477/270"), (some "503/160/19/436/155/451"), (some ⟨2023, 10, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/160/19/436/155/451", ⟨2023, 10, 17, by decide +kernel⟩, ⟨["437/160/325/486/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 17, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
