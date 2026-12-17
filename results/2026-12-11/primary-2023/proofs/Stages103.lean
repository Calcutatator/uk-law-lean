import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/416/477/155"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/270"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/325"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/342"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/363"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/378"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/396"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/416"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/1"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/20"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/40"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/64"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/416/477/81"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/97"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/109"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/416/477/122"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/0"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/155"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/270"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/325"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/342"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/363"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/378"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/1/477/396"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/20/477/0"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/155"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/270"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/325"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/342"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/363"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/378"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/396"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/416"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/1"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/20"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/40"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/20/477/64"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/81"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/97"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/109"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/122"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/133"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/144"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/156"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/171"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/182"), (some "495/160/43/483/270/462"), (some ⟨2024, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/43/483/270/462", ⟨2024, 1, 15, by decide +kernel⟩, ⟨["494/160/353/486/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/486/20/477/0"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/155"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/20/477/270"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/325"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/342"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/363"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/378"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/396"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/416"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/1"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/20"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/40"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/64"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/81"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/20/477/97"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/109"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/122"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/133"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/144"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/156"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/171"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/20/477/182"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/40/477/0"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/155"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/270"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/325"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/40/477/342"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/363"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/378"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/396"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/416"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/1"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/20"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/40"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/64"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/81"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/97"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/109"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/353/486/40/477/122"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/133"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/144"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/40/477/156"), (some "494/160/353/487/181/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/353/487/181/270/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/353/487/151", "494/160/353/486/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/353/486/64/477/0"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/64/477/155"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/64/477/270"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/64/477/325"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/64/477/342"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/486/64/477/363"), none, (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/325/0"), (some "495/162/25/483/155/0/433"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/353/487/325/155"), (some "495/162/25/483/155/0/433"), (some ⟨2025, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
