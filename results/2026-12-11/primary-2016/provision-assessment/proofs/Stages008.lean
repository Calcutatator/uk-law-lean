import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/396/449/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/353"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/372"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/396"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/1"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/21"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/42"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/396/449/62"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/396/449/0"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/150"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/256"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/293"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/312"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/332"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/353"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/372"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/396"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/1"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/21"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/396/449/42"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/396/449/62"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/419/449/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/292"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/329"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/330"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/331"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/419/449/353"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/419/449/372"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/353"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/372"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/396"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/420/449/1"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/420/449/21"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/353"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/372"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/396"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/1"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/421/449/21"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/1/449/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/353"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/372"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/396"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/1"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/21"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/42"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/1/449/62"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/80"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/1/449/0"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/150"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/256"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/293"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/312"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/332"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/353"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/372"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/396"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/1"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/1/449/21"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/42"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/62"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/1/449/80"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/21/449/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/21/449/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/21/449/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/21/449/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/21/449/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/21/449/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/21/449/0"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/21/449/150"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
