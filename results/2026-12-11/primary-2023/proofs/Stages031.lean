import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/33"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/35"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/37"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/39"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/41"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/44"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/45"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/49"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/50"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/53"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/54"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/57"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/59"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/62"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/65"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/66"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/68"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/70"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/72"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/73"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/75"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/77"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/78"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/80"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/82"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/84"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/87"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/89"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/90"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/91"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/92"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/93"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/95"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/96"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/98"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/99"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/100"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/101"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/102"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/104"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/105"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/106"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/107"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/108"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/110"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/111"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/114"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/115"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/20/477/116"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/20/477/117"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/0"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/155"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/270"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/325"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/342"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/363"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/378"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/396"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/416"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/1"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/40/477/20"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/40/477/40"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/64/477/0"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/64/477/155"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/155"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/363"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/378"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/396"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/81/477/416"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/1"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/20"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/40"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/64"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/81"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/97"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/81/477/109"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/160/79/483/155/433"), (some ⟨2023, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/155/433", ⟨2023, 12, 14, by decide +kernel⟩, ⟨["494/160/259/487/0/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/160/79/483/270/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/270/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/0/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/160/79/483/342/433"), (some ⟨2024, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/342/433", ⟨2024, 6, 30, by decide +kernel⟩, ⟨["494/160/259/487/0/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/160/391/483/155/433"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/0/0"), (some "495/160/391/483/270/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/0"), (some "495/160/391/483/342/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/155"), (some "495/160/391/483/155/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/325"), (some "495/160/391/483/155/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/342"), (some "495/160/391/483/155/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/0/363"), (some "495/160/391/483/155/439"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/155/0"), (some "495/160/79/483/363/433"), (some ⟨2023, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/155/0"), (some "495/160/391/483/325/433"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/155/155"), (some "495/160/391/483/155/442"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/155/270"), (some "495/160/391/483/155/442"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/270"), (some "495/160/391/483/155/445"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/325"), (some "495/160/391/483/325/439"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
