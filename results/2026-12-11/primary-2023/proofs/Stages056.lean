import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/270/477/342"), (some "495/161/359/483/155/451"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/270/477/363"), (some "495/161/359/483/155/451"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/270/477/378"), (some "495/161/359/483/155/451"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/0"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/155"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/270"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/325"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/342"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/363"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/378"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/396"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/416"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/325/477/1"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/325/477/20"), (some "495/161/359/483/155/462"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/342/477/270/155/445"), (some "495/161/359/483/155/474"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/342/477/270/155/448"), (some "495/161/359/483/155/474"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/0"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/155"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/270"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/325"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/342"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/363"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/378"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/396"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/363/477/416"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/1"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/20"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/40"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/363/477/64"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/378/477/0"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/378/477/155"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/378/477/270"), (some "495/161/359/483/155/492"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/396/477/0"), (some "495/161/359/483/155/502"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/396/477/155"), (some "495/161/359/483/155/502"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/396/477/270"), (some "495/161/359/483/155/502"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/396/477/325"), (some "495/161/359/483/155/502"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/327/486/396/477/342"), (some "495/161/359/483/155/502"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/0"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/270"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/325"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/342"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/363"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/378"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/396"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/416"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/327/486/64/477/20"), (some "495/161/359/483/155/440"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/328/487/0"), (some "494/160/328/487/270/342"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/487/155"), (some "494/160/328/487/270/325"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/328/487/270/325", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/328/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/328/487/270"), (some "494/160/328/487/270/270"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/328/487/270/270", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/328/487/270"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/328/486/477/0"), (some "494/160/328/487/270/342"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/155"), (some "494/160/328/487/270/342"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/270"), (some "494/160/328/487/270/342"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/325"), (some "494/160/328/487/270/342"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/342"), (some "494/160/328/487/270/342"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/363"), (some "494/160/328/487/270/342"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/378"), (some "494/160/328/487/270/342"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/396"), (some "494/160/328/487/270/342"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/416"), (some "494/160/328/487/270/342"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/1"), (some "494/160/328/487/270/342"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/328/486/477/20"), (some "494/160/328/487/270/342"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/328/486/477/40"), (some "494/160/328/487/270/342"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/329/487/0"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/155"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/270"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/325"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/342"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/363"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/378"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/396"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/487/416"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/329/486"), none, (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/333/487/0"), (some "494/160/333/487/155/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/333/487/155"), (some "494/160/333/487/155/325"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/333/487/155/325", ⟨2023, 9, 18, by decide +kernel⟩, ⟨["494/160/333/487/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/487/0"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/487/155"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/487/270"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/487/325"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/487/342"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/487/363"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/487/378"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/486/477/0"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/486/477/155"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/486/477/270"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/486/477/325"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/334/486/477/342"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/486/477/363"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/486/477/378"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/334/486/477/396"), (some "494/160/334/487/378/155"), (some ⟨2023, 11, 18, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/334/487/378/155", ⟨2023, 11, 18, by decide +kernel⟩, ⟨["494/160/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 18, by decide +kernel⟩], 1),
  (⟨(some "494/160/336/487/0"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/487/155"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/487/270"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/487/325"), (some "494/160/336/487/325/325"), (some ⟨2023, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/336/486/477/0"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/155"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/270"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/336/486/477/325"), (some "494/160/336/487/325/155"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
