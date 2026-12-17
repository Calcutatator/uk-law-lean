import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/417/155"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/417/363"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/417/270"), (some "503/161/406/436/155/0/442"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/442", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/417/270", "437/160/270/487/417/325", "437/160/270/487/417/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/417/325"), (some "503/161/406/436/155/0/442"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/442", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/417/270", "437/160/270/487/417/325", "437/160/270/487/417/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/417/342"), (some "503/161/406/436/155/0/442"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/442", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/417/270", "437/160/270/487/417/325", "437/160/270/487/417/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/419"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/419/0"), (some "503/161/406/436/155/0/445"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/445", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/419/0", "437/160/270/487/419/155", "437/160/270/487/419/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/419/155"), (some "503/161/406/436/155/0/445"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/445", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/419/0", "437/160/270/487/419/155", "437/160/270/487/419/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/419/325"), (some "503/161/406/436/155/0/445"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/445", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/419/0", "437/160/270/487/419/155", "437/160/270/487/419/325"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨none, (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 6),
  (⟨(some "437/160/270/487/421"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/421/0"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 17 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/421/270"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/421/325"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/421/155"), (some "503/161/406/436/155/0/448"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/448", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/421/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/422"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/422"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/424"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/424"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/425"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/425/0"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/425/155"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/425/270"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/425/325"), (some "503/161/406/436/155/0/451"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/451", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/425/325", "437/160/270/487/425/342", "437/160/270/487/425/363", "437/160/270/487/425/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/425/342"), (some "503/161/406/436/155/0/451"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/451", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/425/325", "437/160/270/487/425/342", "437/160/270/487/425/363", "437/160/270/487/425/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/425/363"), (some "503/161/406/436/155/0/451"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/451", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/425/325", "437/160/270/487/425/342", "437/160/270/487/425/363", "437/160/270/487/425/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/425/378"), (some "503/161/406/436/155/0/451"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/451", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/425/325", "437/160/270/487/425/342", "437/160/270/487/425/363", "437/160/270/487/425/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/427"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/427"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/428"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/428"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/429"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/429"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/431"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/431"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/2"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/2/325/433"), (some "503/161/406/436/155/0/453"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/453", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/2/325/433"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/6"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/6/0"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/6/155"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/6/325"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/6/270"), (some "503/161/406/436/155/0/455"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/455", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/6/270", "437/160/270/487/6/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/6/342"), (some "503/161/406/436/155/0/455"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/455", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/6/270", "437/160/270/487/6/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/7"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/7/0"), (some "503/161/406/436/155/155/433"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/161/406/436/155/155/433", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/7/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "437/160/270/487/7/0"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/7/155"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/8"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/8/155"), (some "503/161/406/436/155/155/439"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/161/406/436/155/155/439", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/8/155"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "437/160/270/487/8/155"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/9"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/9"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/10"), (some "503/161/406/436/155/0/457"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/457", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/10"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/10"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/12"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/12/342"), (some "503/161/406/436/155/155/442"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/161/406/436/155/155/442", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/12/342"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "437/160/270/487/12/342"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/14"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/14/270/433"), (some "503/161/406/436/155/155/445"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/161/406/436/155/155/445", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/14/270/433"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "437/160/270/487/14/270/433"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/17"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/17"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/18"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/18"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/21"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/21"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/24"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/24"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/26"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/26"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/27"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/27"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/29"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/29/342"), (some "503/161/406/436/155/0/462"), (some ⟨2024, 9, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/155/0/462", ⟨2024, 9, 9, by decide +kernel⟩, ⟨["437/160/270/487/29/342"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "437/160/270/487/32"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/32"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/33"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/33"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/35"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/35"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/37"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/37"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/39"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/39"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/487/41"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/41"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/44"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/44"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/45"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/45"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/49"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/49"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/50"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/50"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/487/53"), (some "503/161/406/436/270/439"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "437/160/270/487/53"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
