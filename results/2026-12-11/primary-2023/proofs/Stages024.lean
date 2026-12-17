import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/293"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/304"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/312"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/316"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/317"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/319"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/322"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/324"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/326"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/327"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/328"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/329"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/333"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/334"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/336"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/337"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/339"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/340"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/343"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/345"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/346"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/349"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/351"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/352"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/353"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/355"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/486/477/358"), (some "494/160/156/487/270/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/156/487/0"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/487/0"), (some "495/160/418/483/155/433"), (some ⟨2023, 8, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/487/155"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/0"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/155"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/270"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/325"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/342"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/363"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/378"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/396"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/416"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/1"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/20"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/40"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/64"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/81"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/97"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/109"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/122"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/133"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/144"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/156"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/171"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/182"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/193"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/204"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/215"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/226"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/237"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/248"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/259"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/271"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/282"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/293"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/304"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/312"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/316"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/317"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/319"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/322"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/324"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/326"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/327"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/328"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/329"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/333"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/334"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/336"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/337"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/339"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/340"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/343"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/345"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/346"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/349"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/351"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/156/486/477/352"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/353"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/355"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/358"), (some "495/162/327/483/155"), (some ⟨2025, 1, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/156/486/477/340"), (some "495/160/418/483/155/439"), (some ⟨2023, 8, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/171/487/0"), (some "494/160/171/487/363"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/171/487/363", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/171/487/155"), (some "494/160/171/487/363"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/171/487/363", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/171/487/270"), (some "494/160/171/487/363"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/171/487/363", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/171/487/325"), (some "494/160/171/487/363"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/171/487/363", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/171/487/342"), (some "494/160/171/487/363"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/171/487/363", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/171/487/363"), (some "494/160/171/487/363"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/171/487/363", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "494/160/171/487/378"), (some "494/160/171/487/363"), (some ⟨2023, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/171/487/363", ⟨2023, 5, 24, by decide +kernel⟩, ⟨["494/160/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 5, 24, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
