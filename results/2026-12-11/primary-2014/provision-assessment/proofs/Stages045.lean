import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/1/428/335"), (some "443/156/371/392/152/396"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/1/428/352"), (some "443/156/371/392/152/396"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/1/428/369"), (some "443/156/371/392/152/396"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/1/428/1"), (some "443/156/371/392/152/396"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/1/428/18"), (some "443/156/371/392/152/396"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/0"), (some "443/157/360/392/257/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/152"), (some "443/157/360/392/257/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/257"), (some "443/157/360/392/257/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/287"), (some "443/157/360/392/257/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/308"), (some "443/157/360/392/257/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/322"), (some "443/157/360/392/257/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/0"), (some "443/156/371/392/152/400"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/18/428/152"), (some "443/156/371/392/152/400"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/257"), (some "443/156/371/392/152/400"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/287"), (some "443/156/371/392/152/400"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/308"), (some "443/156/371/392/152/400"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/18/428/322"), (some "443/156/371/392/152/400"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/298"), (some "443/158/332/392/257"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/152/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/152/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 2, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/152/257"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 2, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/152/287"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 2, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/257"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/287"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/308"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/322"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/335"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/352"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/369"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/1"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/18"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/32"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/52"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/64"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/78"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/90"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/105"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/122"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/137"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/153"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/179"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/192"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/204"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/217"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/232"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/240"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/245"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/250"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/254"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/258"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/261/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/261/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/261/257"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/261/287"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/265"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/266"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/271"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/272"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/275"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/279"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/283"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/285"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/288"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/291"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/294"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/296/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/296/287"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/296/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/296/257"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/297/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/297/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/297/257"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/300/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/300/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/300/257"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/300/287"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/304"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/305"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/306"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/309/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/309/257"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/309/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/310"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/311"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/312"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/314"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/315"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/317"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/318"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/320"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/321"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/323"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/324"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/325"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/326"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
