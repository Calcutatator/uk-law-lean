import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/487/378"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/282"), (some "495/162/25/483/155/0/442"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/25/483/155/0/442", ⟨2025, 11, 18, by decide +kernel⟩, ⟨["494/160/353/487/282"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/293"), (some "495/162/25/483/155/0/445"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/25/483/155/0/445", ⟨2025, 11, 18, by decide +kernel⟩, ⟨["494/160/353/487/293"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/304"), (some "495/162/25/483/155/0/448"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/25/483/155/0/448", ⟨2025, 11, 18, by decide +kernel⟩, ⟨["494/160/353/487/304"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/312"), (some "495/162/25/483/155/0/451"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/25/483/155/0/451", ⟨2025, 11, 18, by decide +kernel⟩, ⟨["494/160/353/487/312"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/329"), (some "495/162/25/483/155/0/453"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/162/25/483/155/0/453", ⟨2025, 11, 18, by decide +kernel⟩, ⟨["494/160/353/487/329"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/487/333"), (some "495/162/25/483/155/0/455"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/25/483/155/0/455", ⟨2025, 11, 18, by decide +kernel⟩, ⟨["494/160/353/487/333"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/340"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/345"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/362/155"), (some "495/162/25/483/155/0/462"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/369"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/370"), (some "495/162/315/483/155/433"), (some ⟨2025, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/155/433", ⟨2025, 3, 18, by decide +kernel⟩, ⟨["494/160/353/487/370", "494/160/353/487/372"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/487/372"), (some "495/162/315/483/155/433"), (some ⟨2025, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/155/433", ⟨2025, 3, 18, by decide +kernel⟩, ⟨["494/160/353/487/370", "494/160/353/487/372"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/375"), (some "495/162/315/483/155/439"), (some ⟨2025, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/155/439", ⟨2025, 3, 18, by decide +kernel⟩, ⟨["494/160/353/487/375"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/377"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/379"), (some "495/162/315/483/155/442"), (some ⟨2025, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/155/442", ⟨2025, 3, 18, by decide +kernel⟩, ⟨["494/160/353/487/379"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/75/155"), (some "495/162/315/483/155/445"), (some ⟨2025, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/155/445", ⟨2025, 3, 18, by decide +kernel⟩, ⟨["494/160/353/487/75/155"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/132"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/132"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/154"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/157"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/158"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/159"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/164"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/487/165"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/166"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/167"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/0/477/0"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/155"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/270"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/325"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/342"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/363"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/378"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/396"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/416"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/0/477/1"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/20"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/40"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/64"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/81"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/97"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/109"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/122"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/133"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/144"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/156"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/171"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/0/477/182"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/193"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/204"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/0/477/215"), (some "495/163/355/483/155"), (some ⟨2026, 1, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/0"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/155"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/270"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/325"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/342"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/363"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/378"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/396"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/155/477/416"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/1"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/353/486/155/477/40"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/64"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/81"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/97"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/109"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/122"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/133"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/144"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/156"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/155/477/171"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/182"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/193"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/204"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/215"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/226"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/237"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/248"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/259"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/271"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/282"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/155/477/293"), none, (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/396/477/144"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/156"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/171"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/182"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/193"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/204"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/215"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/226"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/237"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/248"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/259"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/271"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
