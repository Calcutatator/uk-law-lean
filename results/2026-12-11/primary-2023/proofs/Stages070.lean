import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/105"), (some "495/161/414/483/155/433"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/414/483/155/433", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/105"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/106"), (some "494/160/346/487/309/155/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/107"), (some "494/160/346/487/309/155/451"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/451", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/107"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/108"), (some "494/160/346/487/309/155/453"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/453", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/110"), (some "494/160/346/487/309/270/451"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/111"), (some "495/161/293/483/270/433/457"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/457", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/111", "494/160/346/487/114"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/111"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/114"), (some "495/161/293/483/270/433/457"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/457", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/111", "494/160/346/487/114"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/114"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/115"), (some "495/161/293/483/270/433/458"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/458", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/115", "494/160/346/487/116", "494/160/346/487/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/115"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/116"), (some "495/161/293/483/270/433/458"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/458", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/115", "494/160/346/487/116", "494/160/346/487/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/116"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/117"), (some "495/161/293/483/270/433/458"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/458", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/115", "494/160/346/487/116", "494/160/346/487/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/117"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/118"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "495/161/293/483/270/433/459"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/459", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/118/0", "494/160/346/487/118/270", "494/160/346/487/118/325", "494/160/346/487/118/342", "494/160/346/487/118/363", "494/160/346/487/118/378", "494/160/346/487/118/396", "494/160/346/487/118/416", "494/160/346/487/118/1"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "494/160/346/487/118/155"), (some "495/161/426/483/155/433"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/426/483/155/433", ⟨2024, 10, 1, by decide +kernel⟩, ⟨["494/160/346/487/118/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/119"), (some "495/161/293/483/270/433/460"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/460", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/119"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/120"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "495/161/293/483/270/433/497"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/497", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/120/0", "494/160/346/487/120/270", "494/160/346/487/120/325", "494/160/346/487/120/342"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "494/160/346/487/120/155"), (some "495/161/426/483/155/439"), (some ⟨2024, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/426/483/155/439", ⟨2024, 10, 1, by decide +kernel⟩, ⟨["494/160/346/487/120/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 10, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/121"), (some "494/160/346/487/309/155/455/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/455/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/121", "494/160/346/487/123"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/123"), (some "494/160/346/487/309/155/455/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/455/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/121", "494/160/346/487/123"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/124"), (some "495/161/293/483/270/433/498"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/498", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/124", "494/160/346/487/125", "494/160/346/487/126"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/124"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/125"), (some "495/161/293/483/270/433/498"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/498", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/124", "494/160/346/487/125", "494/160/346/487/126"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/125"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/126"), (some "495/161/293/483/270/433/498"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/498", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/124", "494/160/346/487/125", "494/160/346/487/126"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/126"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/127"), (some "494/160/346/487/309/155/455/458"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/128"), (some "494/160/346/487/309/155/455/458"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/129"), (some "495/161/293/483/270/433/499"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/499", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/129", "494/160/346/487/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/129"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/130"), (some "495/161/293/483/270/433/499"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/293/483/270/433/499", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/346/487/129", "494/160/346/487/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/130"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/131/0"), (some "495/161/293/483/270/433/500"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/131/155"), (some "495/161/293/483/270/433/500"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/131/270"), (some "495/161/293/483/270/433/500"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/131/155"), (some "494/160/346/487/309/155/455/459"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/131/270"), (some "494/160/346/487/309/155/455/459"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/132"), (some "495/161/293/483/270/433/461"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/132"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/134"), (some "494/160/346/487/309/155/455/460"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/455/460", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/134", "494/160/346/487/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/135"), (some "494/160/346/487/309/155/455/460"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/455/460", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/134", "494/160/346/487/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/136"), (some "495/161/414/483/155/439/457"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/457", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/136", "494/160/346/487/137", "494/160/346/487/138"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/136"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/137"), (some "495/161/414/483/155/439/457"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/457", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/136", "494/160/346/487/137", "494/160/346/487/138"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/137"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/138"), (some "495/161/414/483/155/439/457"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/457", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/136", "494/160/346/487/137", "494/160/346/487/138"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/138"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/139"), (some "495/161/414/483/155/439/458"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/458", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/139"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/140"), (some "495/161/414/483/155/439/459"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/459", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/140"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/140"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/141"), (some "495/161/414/483/155/439/460"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/460", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/141", "494/160/346/487/142", "494/160/346/487/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/141"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/142"), (some "495/161/414/483/155/439/460"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/460", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/141", "494/160/346/487/142", "494/160/346/487/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/142"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/143"), (some "495/161/414/483/155/439/460"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/460", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/141", "494/160/346/487/142", "494/160/346/487/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/143"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/145"), (some "495/161/414/483/155/439/497"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/497", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/145", "494/160/346/487/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/145"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/146"), (some "495/161/414/483/155/439/497"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/497", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/145", "494/160/346/487/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/146"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/147"), (some "495/161/414/483/155/439/498"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/498", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/147", "494/160/346/487/148", "494/160/346/487/149", "494/160/346/487/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/147"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/148"), (some "495/161/414/483/155/439/498"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/498", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/147", "494/160/346/487/148", "494/160/346/487/149", "494/160/346/487/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/148"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/149"), (some "495/161/414/483/155/439/498"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/498", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/147", "494/160/346/487/148", "494/160/346/487/149", "494/160/346/487/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/149"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/150"), (some "495/161/414/483/155/439/498"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/498", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/147", "494/160/346/487/148", "494/160/346/487/149", "494/160/346/487/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/150"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/151"), (some "495/161/414/483/155/439/499"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/499", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/151", "494/160/346/487/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/151"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/152"), (some "495/161/414/483/155/439/499"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/499", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/151", "494/160/346/487/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/152"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/153"), (some "495/161/414/483/155/439/500"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/500", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/153", "494/160/346/487/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/153"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/154"), (some "495/161/414/483/155/439/500"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/439/500", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/153", "494/160/346/487/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/154"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/157"), (some "495/161/414/483/155/439/461"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/346/487/157"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/158"), (some "495/161/414/483/155/439/505"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/346/487/158"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/159"), (some "494/160/346/487/309/270"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/270", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/346/478/0", "494/160/346/487/0", "494/160/346/487/155", "494/160/346/487/270", "494/160/346/487/325", "494/160/346/487/342", "494/160/346/487/363", "494/160/346/487/378", "494/160/346/487/396", "494/160/346/487/416", "494/160/346/487/1", "494/160/346/487/20", "494/160/346/487/40", "494/160/346/487/64", "494/160/346/487/81", "494/160/346/487/97", "494/160/346/487/109", "494/160/346/487/122", "494/160/346/487/133", "494/160/346/487/144", "494/160/346/487/156", "494/160/346/487/171", "494/160/346/487/182", "494/160/346/487/193", "494/160/346/487/204", "494/160/346/487/215", "494/160/346/487/226", "494/160/346/487/237", "494/160/346/487/248", "494/160/346/487/259", "494/160/346/487/271", "494/160/346/487/282", "494/160/346/487/293", "494/160/346/487/304", "494/160/346/487/312", "494/160/346/487/316", "494/160/346/487/317", "494/160/346/487/319", "494/160/346/487/322", "494/160/346/487/324", "494/160/346/487/326", "494/160/346/487/327", "494/160/346/487/328", "494/160/346/487/329", "494/160/346/487/333", "494/160/346/487/334", "494/160/346/487/336", "494/160/346/487/337", "494/160/346/487/339", "494/160/346/487/340", "494/160/346/487/343", "494/160/346/487/345", "494/160/346/487/346", "494/160/346/487/349", "494/160/346/487/351", "494/160/346/487/352", "494/160/346/478/270", "494/160/346/487/65", "494/160/346/487/66", "494/160/346/487/68", "494/160/346/487/70", "494/160/346/487/72", "494/160/346/487/73", "494/160/346/487/75", "494/160/346/487/77", "494/160/346/487/78", "494/160/346/487/80", "494/160/346/487/82", "494/160/346/487/84", "494/160/346/487/87", "494/160/346/487/101", "494/160/346/487/104", "494/160/346/487/173", "494/160/346/487/174", "494/160/346/487/175", "494/160/346/487/176", "494/160/346/478/1", "494/160/346/487/216", "494/160/346/487/217", "494/160/346/487/218", "494/160/346/487/219", "494/160/346/487/231", "494/160/346/487/232", "494/160/346/487/278"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/346/487/164"), (some "494/160/346/487/309/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/346/487/309/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/164"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/165"), (some "494/160/346/487/309/155/462"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/346/487/309/155/462", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/346/487/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/166"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/167"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/168"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/169"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/346/487/170"), (some "495/161/414/483/155/442"), (some ⟨2024, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"495/161/414/483/155/442", ⟨2024, 9, 10, by decide +kernel⟩, ⟨["494/160/346/487/170"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "494/160/346/487/170"), (some "494/160/346/487/309/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
