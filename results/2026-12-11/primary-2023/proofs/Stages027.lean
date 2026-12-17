import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/215"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/226"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/237"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/248"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/259"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/271"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/282"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/293"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/304"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/312"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/316"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/317"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/319"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/322"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/324"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/326"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/327"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/328"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/329"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/333"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/334"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/336"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/337"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/339"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/340"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/343"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/345"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/346"), (some "494/160/259/487/405/155/439"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/439", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/346"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/349"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/351"), (some "494/160/259/487/405/155/442"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/442", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/351"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/352"), (some "494/160/259/487/405/155/445"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/445", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/352"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/353"), (some "494/160/259/487/405/0/448"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/487/355"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/358"), (some "494/160/259/487/405/155/448"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/448", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/358"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/362"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/364"), (some "494/160/259/487/405/155/451"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/451", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/365"), (some "494/160/259/487/405/155/453"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/453", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/365"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/366"), (some "494/160/259/487/405/155/455"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/455", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/366"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/368"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/369"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/370"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/372"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/373"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/375"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/377"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/379"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/380"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/384"), (some "494/160/259/487/405/155/457"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/155/457", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/384"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/385"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/387"), (some "494/160/259/487/405/155/462"), (some ⟨2023, 8, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"494/160/259/487/405/155/462", ⟨2023, 8, 29, by decide +kernel⟩, ⟨["494/160/259/487/387"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/388"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/389"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/390"), (some "494/160/259/487/405/0/451"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/451", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/487/390"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/392"), (some "494/160/259/487/405/0/453"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/453", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/487/392"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/394"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/487/397"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/399"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/400"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/402"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/403"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/487/404"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/405"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/487/407"), (some "494/160/259/487/405/0/433"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/259/487/405/0/433", ⟨2023, 6, 29, by decide +kernel⟩, ⟨["494/160/259/478/378", "494/160/259/487/397", "494/160/259/487/399", "494/160/259/487/400", "494/160/259/487/402", "494/160/259/487/403", "494/160/259/487/404", "494/160/259/487/405", "494/160/259/487/407"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "494/160/259/486/0/478/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/0/478/155"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/0/478/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/0/478/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/0/478/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/345"), (some "494/160/259/487/405/0/439"), (some ⟨2023, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/259/486/155/477/0"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/155"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/270"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/325"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/342"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/363"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/378"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/396"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/416"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/1"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/20"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/40"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/64"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/81"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/97"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/259/486/155/477/109"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/122"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/133"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/144"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/156"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/171"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/182"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/193"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/204"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/215"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/226"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/259/486/155/477/237"), (some "494/160/259/487/405/270"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
