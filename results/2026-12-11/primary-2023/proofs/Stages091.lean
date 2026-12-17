import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/133"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/144"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/156"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/171"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/182"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/193"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/204"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/215"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/226"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/237"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/248"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/259"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/271"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/282"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/293"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/304"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/312"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/316"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/317"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/319"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/322"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/324"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/326"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/327"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/328"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/329"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/333"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/334"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/336"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/337"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/339"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/340"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/343"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/345"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/346"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/349"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/351"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/352"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/353"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/355"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/358"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/362"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/364"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/365"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/366"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/368"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/369"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/370"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/372"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/373"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/375"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/377"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/379"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/380"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/384"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/385"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/387"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/388"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/389"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/390"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/392"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/394"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/397"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/399"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/400"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/402"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/403"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/404"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/405"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/407"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/410"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/413"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/417"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/419"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/421"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/422"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/424"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/425"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/427"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/428"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/429"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/431"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/2"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/6"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/7"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/8"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/9"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/10"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/12"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/14"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/17"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/18"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/21"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/24"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/26"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/27"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
