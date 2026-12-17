import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/27"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/29"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/32"), (some "495/161/335/483/270/439"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/335/483/270/439", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/32"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/32"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/33"), (some "495/161/335/483/270/442"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/335/483/270/442", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/33"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/33"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/35"), (some "495/161/335/483/270/445"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/335/483/270/445", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/35"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 25, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/35"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/37"), (some "495/161/335/483/270/448"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/335/483/270/448", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/37"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/37"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/39"), (some "495/161/335/483/270/451"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/335/483/270/451", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/39"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/39"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/41"), (some "495/161/335/483/270/453"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/335/483/270/453", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/41"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/44"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/45"), (some "495/161/335/483/270/455"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/335/483/270/455", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/45"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 25, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/45"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/49"), (some "495/161/421/483/155/451"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/421/483/155/451", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/49"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/49"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/50"), (some "495/161/335/483/270/457"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/335/483/270/457", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/50"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 25, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/50"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/53"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/54"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/57"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/59"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/62"), (some "495/161/421/483/155/453"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/421/483/155/453", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/62"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/62"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/65"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/66"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/68"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/70"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/72"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/73"), (some "495/161/421/483/270"), (some ⟨2024, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/421/483/270", ⟨2024, 2, 12, by decide +kernel⟩, ⟨["494/160/352/487/73"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 2, 12, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/73"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/75"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/77"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/78"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/80"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/82"), (some "495/161/421/483/155/455"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/455", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/82"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/82"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/84"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/87"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/89"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/90"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/91"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/92"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/93"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/95"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/96"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/98"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/99"), (some "494/160/352/487/221/325"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/100"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/101"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/102"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/104"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/105"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/106"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/107"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/108"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/110"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/111"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/114"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/115"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/116"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/117"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/118"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/119"), (some "494/160/352/487/221/342"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/120"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/121"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/123"), (some "494/160/352/487/221/363"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/363", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/478/378", "494/160/352/487/120", "494/160/352/487/121", "494/160/352/487/123"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/124"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/124/378"), (some "495/161/323/483/155/455"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/323/483/155/455", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/124/378"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/125"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/126"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/127"), (some "495/163/120/483/155/433"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/433", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/487/127"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/127"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/128"), (some "495/163/120/483/155/439"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/439", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/487/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/128"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/129"), (some "495/163/120/483/155/442"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/442", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/487/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/129"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/130"), (some "495/163/120/483/155/445"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/445", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/487/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/130"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/131"), (some "495/163/120/483/155/448"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/448", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/487/131"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/131"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/132"), (some "495/163/120/483/155/451"), (some ⟨2026, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/163/120/483/155/451", ⟨2026, 4, 14, by decide +kernel⟩, ⟨["494/160/352/487/132"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 4, 14, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/132"), (some "494/160/352/487/221/378"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/134"), (some "495/161/421/483/155/457"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/457", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/134"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/135"), none, (some ⟨2025, 12, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/135"), (some "495/161/323/483/270/433"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/135"), (some "495/161/421/483/155/462"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/421/483/155/462", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/135"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/135"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/136"), (some "495/161/323/483/155/457"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/323/483/155/457", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/136"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/136"), (some "494/160/352/487/221/378"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/137"), none, (some ⟨2026, 2, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/137"), (some "495/161/323/483/155/462"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/323/483/155/462", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/137"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
