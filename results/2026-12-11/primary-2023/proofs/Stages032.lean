import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/342"), (some "495/160/391/483/325/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/363"), (some "495/160/391/483/325/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/378"), (some "495/160/391/483/155/448"), (some ⟨2023, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/396"), (some "495/160/391/483/325/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/416/0"), (some "495/160/79/483/1/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/416/0", "494/160/259/487/416/155", "494/160/259/487/416/270", "494/160/259/487/416/325", "494/160/259/487/416/342"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/416/155"), (some "495/160/79/483/1/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/416/0", "494/160/259/487/416/155", "494/160/259/487/416/270", "494/160/259/487/416/325", "494/160/259/487/416/342"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/416/270"), (some "495/160/79/483/1/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/416/0", "494/160/259/487/416/155", "494/160/259/487/416/270", "494/160/259/487/416/325", "494/160/259/487/416/342"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/416/325"), (some "495/160/79/483/1/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/416/0", "494/160/259/487/416/155", "494/160/259/487/416/270", "494/160/259/487/416/325", "494/160/259/487/416/342"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/416/342"), (some "495/160/79/483/1/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/416/0", "494/160/259/487/416/155", "494/160/259/487/416/270", "494/160/259/487/416/325", "494/160/259/487/416/342"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/416/363"), (some "495/160/391/483/325/451"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/1"), (some "495/160/79/483/1/439"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/439", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/20"), (some "495/160/391/483/325/453"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/40"), (some "495/160/79/483/1/442"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/442", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/40"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/64"), (some "495/160/391/483/325/455"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/81"), (some "495/160/391/483/325/457"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/97"), (some "495/160/391/483/325/462"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/109"), (some "495/160/391/483/325/464"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/122"), (some "495/160/391/483/325/466"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/133"), (some "495/160/391/483/325/468"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/144"), (some "495/160/391/483/325/470"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/0"), none, (some ⟨2023, 9, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/155"), none, (some ⟨2023, 9, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/270"), none, (some ⟨2023, 9, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/325"), none, (some ⟨2023, 9, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/156/0"), none, (some ⟨2023, 11, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/155"), none, (some ⟨2023, 11, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/270"), none, (some ⟨2023, 11, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/325"), none, (some ⟨2023, 11, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/0"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/155"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/270"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/325"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/156/342"), (some "495/160/423/483/155/270"), (some ⟨2024, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/171"), (some "495/160/79/483/416/0/433"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/79/483/416/0/433", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/171"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2024, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/193"), (some "495/160/391/483/325/474"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/215"), (some "495/160/391/483/325/476"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/226"), (some "495/160/391/483/325/480"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/237"), (some "495/160/79/483/40/433"), (some ⟨2025, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/40/433", ⟨2025, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/237"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/237"), (some "495/160/391/483/325/482"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/248"), (some "495/160/391/483/325/485"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/259"), (some "495/160/391/483/325/490"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/271"), (some "495/160/391/483/325/492"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/282"), (some "495/160/391/483/325/497"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/293"), (some "495/160/391/483/325/502"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/304"), (some "495/160/79/483/416/0/439"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/416/0/439", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/304"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/312"), (some "495/160/391/483/325/505"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/316"), (some "495/160/391/483/325/515"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/317"), (some "495/160/391/483/325/517"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/319"), (some "495/160/391/483/325/434"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/322"), (some "495/160/391/483/325/440"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/324"), (some "495/160/391/483/325/443"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/326"), (some "495/160/391/483/325/446"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/327"), (some "495/160/79/483/378/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/378/433", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/259/487/327"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/327"), (some "495/160/391/483/325/449"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/328"), (some "495/160/79/483/378/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/378/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/259/487/328"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/328"), (some "495/160/391/483/325/452"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/329"), (some "495/160/79/483/20/433"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/20/433", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["494/160/259/487/329"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/329"), (some "495/160/391/483/325/454"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/333"), (some "495/160/391/483/325/456"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/334"), (some "495/160/391/483/325/458"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/336/0"), (some "495/160/79/483/378/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/378/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/259/487/336"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/336/155"), (some "495/160/79/483/378/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/378/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/259/487/336"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/336/378"), (some "495/160/79/483/378/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/378/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/259/487/336"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/336/416"), (some "495/160/79/483/378/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/378/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/259/487/336"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/336/0"), (some "495/160/391/483/325/463/457"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/336/155"), (some "495/160/391/483/325/463/458"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/336/378"), (some "495/160/391/483/325/463/458"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/336/416"), (some "495/160/391/483/325/463/458"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "495/160/79/483/378/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/378/442", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/259/487/336"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .targetUnresolved, [], 1),
  (⟨(some "494/160/259/487/337"), (some "495/160/391/483/325/465"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/339"), (some "495/160/79/483/1/445"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/339"), (some "495/160/79/483/40/439"), (some ⟨2025, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/40/439", ⟨2025, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/339"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/339"), (some "495/160/79/483/64"), (some ⟨2025, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/340"), (some "495/160/79/483/1/448"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/1/448", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/340"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/343"), (some "495/160/79/483/1/451"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/343"), (some "495/160/79/483/20/439"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/79/483/20/439", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["494/160/259/487/343"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/345"), (some "495/160/79/483/40/442"), (some ⟨2025, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/79/483/40/442", ⟨2025, 1, 1, by decide +kernel⟩, ⟨["494/160/259/487/345"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/259/487/345"), (some "495/160/391/483/325/467"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/349"), (some "495/160/391/483/325/469"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/355"), (some "495/160/79/483/396/433"), (some ⟨2023, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/355"), (some "495/160/391/483/325/473"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/362"), (some "495/160/391/483/325/475"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/368"), (some "495/160/391/483/325/479"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/370"), (some "495/160/391/483/325/481"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/372"), (some "495/160/391/483/325/484"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/373"), (some "495/160/391/483/325/488"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/375"), (some "495/160/391/483/325/491"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/377"), (some "495/160/391/483/325/496"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/379/0"), (some "495/160/79/483/416/0/442"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/379/270"), (some "495/160/79/483/416/0/442"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/379/325"), (some "495/160/79/483/416/0/442"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/385"), (some "495/160/391/483/325/501"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/388"), (some "495/160/391/483/325/504"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/389"), (some "495/160/391/483/325/514"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/394"), (some "495/160/391/483/325/516"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "495/160/79/483/155/439"), (some ⟨2023, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
