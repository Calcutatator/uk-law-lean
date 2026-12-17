import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/396/477/282"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/293"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/304"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/312"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/316"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/317"), (some "489/162/276/483/155"), (some ⟨2026, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/319"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/322"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/324"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/326"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/327"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/328"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/396/477/329"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/333"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/334"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/336"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/337"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/339"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/340"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/343"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/345"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/346"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/349"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/396/477/351"), (some "472/161/400/436/155"), (some ⟨2024, 4, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/64/477/0"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/64/477/155"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/64/477/270"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/64/477/325"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/64/477/342"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/64/477/363"), (some "495/162/315/483/270"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/162/315/483/270", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["494/160/353/487/154", "494/160/353/487/157", "494/160/353/487/158", "494/160/353/487/159", "494/160/353/487/164", "494/160/353/487/165", "494/160/353/487/166", "494/160/353/487/167", "494/160/353/486/64"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/355/487/0"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/487/155"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/487/270"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/487/325"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/487/342"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/486/477/0"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/355/486/477/155"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/486/477/270"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/486/477/325"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/355/486/477/342"), none, (some ⟨2023, 12, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 4 := by decide +kernel
