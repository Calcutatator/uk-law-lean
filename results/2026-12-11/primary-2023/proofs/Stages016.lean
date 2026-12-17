import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/379"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/380"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/384"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/385"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/387"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/388"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/389"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/390"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/392"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/394"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/397"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/399"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/400"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/402"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/403"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/404"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/405"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/407"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/410"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/413"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/417"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/419"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/421"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/422"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/424"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/425"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/427"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/428"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/429"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/431"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/2"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/6"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/7"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/8"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/9"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/10"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/12"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/14"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/17"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/18"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/21"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/24"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/26"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/27"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/29"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/32"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/33"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/35"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/37"), (some "438/160/270/487/44/0"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/270/487/44/0", ⟨2023, 6, 14, by decide +kernel⟩, ⟨["438/160/270/487/44", "438/160/270/487/37", "438/160/270/487/39", "438/160/270/487/45"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/270/487/39"), (some "438/160/270/487/44/0"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/270/487/44/0", ⟨2023, 6, 14, by decide +kernel⟩, ⟨["438/160/270/487/44", "438/160/270/487/37", "438/160/270/487/39", "438/160/270/487/45"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/270/487/41"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/44"), (some "438/160/270/487/44/0"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/270/487/44/0", ⟨2023, 6, 14, by decide +kernel⟩, ⟨["438/160/270/487/44", "438/160/270/487/37", "438/160/270/487/39", "438/160/270/487/45"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/270/487/45"), (some "438/160/270/487/44/0"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"438/160/270/487/44/0", ⟨2023, 6, 14, by decide +kernel⟩, ⟨["438/160/270/487/44", "438/160/270/487/37", "438/160/270/487/39", "438/160/270/487/45"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 14, by decide +kernel⟩], 1),
  (⟨(some "438/160/270/487/0"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/155"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/270"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/325"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/342"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/363"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/378"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/396"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/416"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/1"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/20"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/40"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/64"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/81"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/97"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/109"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/122"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/133"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/144"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/156"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/171"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/182"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/193"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/204"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/215"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/226"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/237"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/248"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/259"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/271"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/282"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/293"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/304"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/312"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/316"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/317"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/319"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/322"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/324"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/326"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/327"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/328"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/329"), (some "489/161/321/483/155"), (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
