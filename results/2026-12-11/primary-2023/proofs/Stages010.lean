import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/131"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/132"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/134"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/135"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/136"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/137"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/138"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/139"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/140"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/141"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/142"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/143"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/145"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/146"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/147"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/148"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/149"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/150"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/151"), (some "503/161/406/436/270/445"), (some ⟨2024, 11, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"503/161/406/436/270/445", ⟨2024, 11, 4, by decide +kernel⟩, ⟨["437/160/270/486/0", "437/160/270/486/155", "437/160/270/486/270", "437/160/270/486/325", "437/160/270/486/342", "437/160/270/486/363", "437/160/270/486/378", "437/160/270/486/396", "437/160/270/486/416", "437/160/270/486/1", "437/160/270/486/20", "437/160/270/486/40", "437/160/270/486/64", "437/160/270/486/81"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "437/160/270/486/64/477/0"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/155"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/270"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/325"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/342"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/363"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/378"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/396"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/416"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/1"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/20"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/40"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/64"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/81"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/97"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/109"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/122"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/133"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/144"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/156"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/171"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/182"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/193"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/204"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/215"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/226"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/237"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/248"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/259"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/271"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/282"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/293"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/304"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/312"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/316"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/317"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/319"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/322"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/324"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/326"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/327"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/328"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/329"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/333"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/334"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/336"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/337"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/339"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/340"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/343"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/345"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/346"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/349"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/351"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/352"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/353"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/355"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/358"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/362"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/364"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/365"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/366"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/368"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/369"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/370"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/372"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/373"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/375"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/377"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/379"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/380"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/384"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/385"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/387"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/388"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/389"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/390"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
