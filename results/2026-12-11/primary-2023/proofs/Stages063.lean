import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/122/477/378"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/396"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/416"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/1"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/20"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/40"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/64"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/81"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/97"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/109"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/122"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/133"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/122/477/144"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/156"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/171"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/182"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/193"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/204"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/215"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/226"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/237"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/248"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/259"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/271"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/486/122/477/282"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/486/122/477/293"), (some "494/160/343/487/205/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/343/487/372/0"), (some "495/162/320/483/155/0/433"), (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/372/155"), (some "495/162/320/483/155/0/433"), (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/372/378"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/372/396"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/372/416"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/372/1"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/377"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/2/363/433/459"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/9/64/433/507"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/41/155/433"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/154"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/157"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/158"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/159"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/164"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/165/155"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/165/270"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/165/325"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/166"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/486/396/477/40"), none, (some ⟨2025, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/160/88/483/155/433"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "494/160/343/487/396"), (some "495/160/88/483/155/439"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/439", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/396"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/416"), (some "495/160/88/483/155/442"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/442", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/416", "494/160/343/487/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/1"), (some "495/160/88/483/155/442"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/442", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/416", "494/160/343/487/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/20"), (some "495/160/88/483/155/445"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/445", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/20", "494/160/343/487/40", "494/160/343/487/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/40"), (some "495/160/88/483/155/445"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/445", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/20", "494/160/343/487/40", "494/160/343/487/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/64"), (some "495/160/88/483/155/445"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/445", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/20", "494/160/343/487/40", "494/160/343/487/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/81"), (some "495/160/88/483/155/448"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/448", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/81", "494/160/343/487/97", "494/160/343/487/109", "494/160/343/487/122", "494/160/343/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/97"), (some "495/160/88/483/155/448"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/448", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/81", "494/160/343/487/97", "494/160/343/487/109", "494/160/343/487/122", "494/160/343/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/109"), (some "495/160/88/483/155/448"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/448", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/81", "494/160/343/487/97", "494/160/343/487/109", "494/160/343/487/122", "494/160/343/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/122"), (some "495/160/88/483/155/448"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/448", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/81", "494/160/343/487/97", "494/160/343/487/109", "494/160/343/487/122", "494/160/343/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/144"), (some "495/160/88/483/155/448"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/448", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/81", "494/160/343/487/97", "494/160/343/487/109", "494/160/343/487/122", "494/160/343/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨none, (some "495/160/88/483/155/451"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "495/160/88/483/155/453"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/182"), (some "495/160/88/483/155/455"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/455", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/193/0"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/155"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/270"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/325"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/342"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/363"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/378"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/396"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/416"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/1"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/193/20"), (some "495/160/88/483/155/457"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/204"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/215"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/226"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/237"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/248"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/259"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/271"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/282"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/293"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/304"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/0"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/155"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/343/487/312/270"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/325"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/342"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/363"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/378"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/396"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/416"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/312/1"), (some "495/160/88/483/155/462"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/343/487/316"), (some "495/160/88/483/155/464"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/464", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/316", "494/160/343/487/317", "494/160/343/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/317"), (some "495/160/88/483/155/464"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/464", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/316", "494/160/343/487/317", "494/160/343/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/319"), (some "495/160/88/483/155/464"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/464", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/316", "494/160/343/487/317", "494/160/343/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/343/487/322"), (some "495/160/88/483/155/466"), (some ⟨2024, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/88/483/155/466", ⟨2024, 1, 10, by decide +kernel⟩, ⟨["494/160/343/487/322", "494/160/343/487/324", "494/160/343/487/326"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 10, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
