import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/326"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/327"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/328"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/329"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/333"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/334"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/336"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/337"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/339"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/340"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/343"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/345"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/346"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/349"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/351"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/352"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/353"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/355"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/358"), (some "494/160/352/487/221/155/445"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/445", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/358"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/362"), (some "494/160/352/487/221/155/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/362", "494/160/352/487/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/364"), (some "494/160/352/487/221/155/448"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/448", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/362", "494/160/352/487/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/365"), (some "494/160/352/487/221/155/451"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/451", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/365"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/366"), (some "494/160/352/487/221/155/453"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/453", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/366"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/368"), (some "494/160/352/487/221/155/455"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/455", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/368", "494/160/352/487/369", "494/160/352/487/370"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/369"), (some "494/160/352/487/221/155/455"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/455", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/368", "494/160/352/487/369", "494/160/352/487/370"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/370"), (some "494/160/352/487/221/155/455"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/455", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/368", "494/160/352/487/369", "494/160/352/487/370"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/372"), (some "494/160/352/487/221/155/457"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/457", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/373"), (some "494/160/352/487/221/155/462"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/462", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/373", "494/160/352/487/375", "494/160/352/487/377", "494/160/352/487/379"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/375"), (some "494/160/352/487/221/155/462"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/462", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/373", "494/160/352/487/375", "494/160/352/487/377", "494/160/352/487/379"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/377"), (some "494/160/352/487/221/155/462"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/462", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/373", "494/160/352/487/375", "494/160/352/487/377", "494/160/352/487/379"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/379"), (some "494/160/352/487/221/155/462"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/462", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/373", "494/160/352/487/375", "494/160/352/487/377", "494/160/352/487/379"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/380"), (some "494/160/352/487/221/155/464"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/464", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/380", "494/160/352/487/384"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/384"), (some "494/160/352/487/221/155/464"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/464", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/380", "494/160/352/487/384"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/385"), (some "494/160/352/487/221/155/466"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/466", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/385", "494/160/352/487/387"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/387"), (some "494/160/352/487/221/155/466"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/466", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/385", "494/160/352/487/387"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/388"), (some "494/160/352/487/221/155/468"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/389"), (some "494/160/352/487/221/155/470"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/470", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/389"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/390"), (some "494/160/352/487/221/155/474"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/474", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/390"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/392"), (some "495/161/421/483/155/433"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/433", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/392"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/392"), (some "494/160/352/487/221/155/476"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/394"), (some "494/160/352/487/221/155/480"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/480", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/394", "494/160/352/487/397"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/397"), (some "494/160/352/487/221/155/480"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/480", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/394", "494/160/352/487/397"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/399"), (some "495/161/421/483/155/439"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/421/483/155/439", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/399"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/399"), (some "494/160/352/487/221/155/482"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/400"), (some "494/160/352/487/221/155/485"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/485", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/400", "494/160/352/487/402"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/402"), (some "494/160/352/487/221/155/485"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/485", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/400", "494/160/352/487/402"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/403"), (some "495/161/323/483/155/433"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/323/483/155/433", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/403"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/403"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/404"), (some "495/161/323/483/155/439"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/323/483/155/439", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/404"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/404"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/405"), (some "495/161/323/483/155/442"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/323/483/155/442", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/405"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/405"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/407"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/410"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/413"), (some "495/161/323/483/155/445"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/323/483/155/445", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/413"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/413"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/417"), (some "495/161/323/483/155/448"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/323/483/155/448", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/417"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/419"), (some "495/161/323/483/155/451"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/323/483/155/451", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/419"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/419"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/421"), (some "495/163/121/483/270/433"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/421"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/422"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/424"), (some "495/161/421/483/155/442"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/421/483/155/442", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/424"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/424"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/425"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/427"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/428"), (some "495/163/121/483/155"), (some ⟨2026, 3, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/428"), (some "495/163/121/483/270/439"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/428"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/429"), (some "495/163/121/483/270/442"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/429"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/431"), (some "495/163/121/483/270/445"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/431"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/2"), (some "495/163/121/483/155"), (some ⟨2026, 3, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/2"), (some "495/163/121/483/270/448"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/2"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/6"), (some "495/163/121/483/270/451"), (some ⟨2026, 3, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/6"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/7"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/8"), (some "495/161/335/483/270/433"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/335/483/270/433", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["494/160/352/487/8"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 25, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/8"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/9"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/10"), (some "495/161/335/483/325"), (some ⟨2024, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"495/161/335/483/325", ⟨2024, 7, 25, by decide +kernel⟩, ⟨["494/160/352/487/10"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 7, 25, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/10"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/12"), (some "495/161/421/483/155/445"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/421/483/155/445", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/12"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/12"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/14"), (some "495/161/421/483/155/448"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/421/483/155/448", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["494/160/352/487/14"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/14"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/17"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/18"), (some "495/162/330/483/155/433"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/18"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/21"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/24"), (some "495/161/323/483/155/453"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"495/161/323/483/155/453", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/487/24"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/24"), (some "494/160/352/487/221/270/439"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/26"), (some "494/160/352/487/221/270/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
