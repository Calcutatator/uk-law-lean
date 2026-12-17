import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/319/487/144"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/156"), (some "494/160/319/487/375/325/453"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/487/171"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/182"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/193"), (some "494/160/319/487/375/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/204"), (some "494/160/319/487/375/325/455"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/487/215"), (some "494/160/319/487/375/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/226"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/237"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/248"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/259"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/271"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/319/487/282"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/293"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/304"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/312"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/316"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/317"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/319"), (some "494/160/319/487/375/270/433"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/433", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/271", "494/160/319/487/282", "494/160/319/487/293", "494/160/319/487/304", "494/160/319/487/312", "494/160/319/487/316", "494/160/319/487/317", "494/160/319/487/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/322"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/324"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/326"), (some "494/160/319/487/375/325/457"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/487/327"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/328"), (some "494/160/319/487/375/325/462"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/319/487/329"), (some "494/160/319/487/375/325/464"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/487/333"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/334"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/336"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/337"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/339"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/340"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/343"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/345"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/346"), (some "494/160/319/487/375/270/439"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/439", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/346"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/349"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/351"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/319/487/352"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/353"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/355"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/358"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/362"), (some "495/160/430/483/155/442"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/160/430/483/155/442", ⟨2023, 9, 28, by decide +kernel⟩, ⟨["494/160/319/487/362"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/319/487/362"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/364"), (some "495/160/430/483/155/445"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/160/430/483/155/445", ⟨2023, 9, 28, by decide +kernel⟩, ⟨["494/160/319/487/364"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/319/487/364/378"), (some "494/160/319/487/375/325/466"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/487/365"), (some "495/160/430/483/155/448"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/430/483/155/448", ⟨2023, 9, 28, by decide +kernel⟩, ⟨["494/160/319/487/365"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 9, 28, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/365"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/366"), (some "495/160/430/483/155/451"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/160/430/483/155/451", ⟨2023, 9, 28, by decide +kernel⟩, ⟨["494/160/319/487/366"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 9, 28, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/366"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/319/487/368"), (some "494/160/319/487/375/270/442"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/442", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/368", "494/160/319/487/369", "494/160/319/487/370", "494/160/319/487/372", "494/160/319/487/373"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/369"), (some "494/160/319/487/375/270/442"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/442", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/368", "494/160/319/487/369", "494/160/319/487/370", "494/160/319/487/372", "494/160/319/487/373"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/370"), (some "494/160/319/487/375/270/442"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/442", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/368", "494/160/319/487/369", "494/160/319/487/370", "494/160/319/487/372", "494/160/319/487/373"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/372"), (some "494/160/319/487/375/270/442"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/442", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/368", "494/160/319/487/369", "494/160/319/487/370", "494/160/319/487/372", "494/160/319/487/373"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/373"), (some "494/160/319/487/375/270/442"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/442", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/368", "494/160/319/487/369", "494/160/319/487/370", "494/160/319/487/372", "494/160/319/487/373"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/375"), (some "494/160/319/487/375/270/445"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/445", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/375"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/487/377"), (some "494/160/319/487/375/270/448"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/319/487/375/270/448", ⟨2023, 7, 20, by decide +kernel⟩, ⟨["494/160/319/487/377"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/319/486/0"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/396"), (some "495/160/430/483/155/439/457"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/486/155/477/1"), (some "495/160/430/483/155/439/458"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/486/155/477/20"), (some "495/160/430/483/155/439/459"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/319/486/155/477/0"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/319/486/155/477/155"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/270"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/325"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/342"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/363"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/378"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/396"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/416"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/486/155/477/1"), (some "494/160/319/487/375/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/319/487/343"), (some "495/161/360/483/155"), (some ⟨2024, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/360/483/155", ⟨2024, 5, 1, by decide +kernel⟩, ⟨["494/160/319/487/343"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2024, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "494/160/322/487/0"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/322/487/155"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/322/487/270"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/322/487/325"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/322/487/342"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/322/487/363"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/322/487/378"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/322/487/396"), (some "494/160/322/487/396/155"), (some ⟨2023, 9, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/322/487/396/155", ⟨2023, 9, 20, by decide +kernel⟩, ⟨["494/160/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "494/160/324/487/0"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/487/155"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/487/270"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/487/325"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/487/342"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/487/363"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/324/486/477/0"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/155"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/270"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/325"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/342"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/363"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/378"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/396"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/416"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/324/486/477/1"), (some "494/160/324/487/342"), (some ⟨2023, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/326/487/0"), (some "494/160/326/487/270/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/326/487/155"), (some "494/160/326/487/270/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
