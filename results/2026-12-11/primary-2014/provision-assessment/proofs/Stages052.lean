import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/287/428/32"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/52"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/64"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/78"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/90"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/105"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/122"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/137"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/153"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/179"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/192"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/204"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/287/428/217"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/232"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/240"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/245"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/250"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/254"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/258"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/261"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/265"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/266"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/271"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/272"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/287/428/275"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/279"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/283"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/285"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/288"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/291"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/294"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/296"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/297"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/298"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/300"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/304"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/287/428/305"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/306"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/309"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/310"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/311"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/312"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/314"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/315"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/317"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/318"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/320"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/321"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/287/428/323"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/324"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/325"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/326"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/287/428/328"), (some "443/156/366/392/335/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/0"), (some "443/156/97/392/257/152/389"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/152/0"), (some "443/156/97/392/257/152/394"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/152/287"), (some "443/156/97/392/257/152/394"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/369/394"), (some "443/156/97/392/257/152/396"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/204"), (some "443/156/97/392/257/152/398"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/217/394"), (some "443/156/97/392/257/152/400"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/254"), (some "443/156/97/392/257/152/402"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/261/389"), (some "443/156/97/392/257/152/404"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/257/152/406"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/285/389"), (some "443/156/97/392/257/152/408"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/291"), (some "443/156/97/392/257/152/413"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/257/152/415"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/257/152/417"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/305/0"), (some "443/156/97/392/257/152/419"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/309"), (some "443/156/97/392/257/152/421"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/257/152/425"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/257/152/427"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/257/152/431"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/340/0"), (some "443/156/97/392/257/152/432"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/340/152"), (some "443/156/97/392/257/152/432"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/340/257"), (some "443/156/97/392/257/152/432"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/152/257/389"), (some "443/156/97/392/308/152/389"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/152/308"), (some "443/156/97/392/308/152/389"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/326"), (some "443/156/97/392/308/152/390"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/257/0"), (some "443/156/97/392/308/152/394"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/257/152"), (some "443/156/97/392/308/152/394"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/257/257"), (some "443/156/97/392/308/152/394"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/328/0"), (some "443/156/97/392/308/152/395"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/328/287"), (some "443/156/97/392/308/152/395"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/287"), (some "443/156/97/392/308/152/396"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/334"), (some "443/156/97/392/308/152/397"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/336"), (some "443/156/97/392/308/152/397"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/337"), (some "443/156/97/392/308/152/397"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/339"), (some "443/156/97/392/308/152/397"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/308/152/398"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/341/394"), (some "443/156/97/392/308/152/399"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/322"), (some "443/156/97/392/308/152/400"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/335/394"), (some "443/156/97/392/308/152/402"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/308/152/404"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/232/394"), (some "443/156/97/392/308/152/406"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/245/394"), (some "443/156/97/392/308/152/408"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/308/152/413"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/258/394"), (some "443/156/97/392/308/152/415"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
