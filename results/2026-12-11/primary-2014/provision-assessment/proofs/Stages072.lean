import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/287/428/179"), (some "443/156/249/392/257/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/204"), (some "443/156/249/392/257/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/217"), (some "443/156/249/392/257/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/245"), (some "443/156/249/392/257/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/250"), (some "443/156/249/392/257/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/308/428/0"), (some "443/156/249/392/257/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/308/428/152"), (some "443/156/249/392/257/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/308/428/257"), (some "443/156/249/392/257/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/308/428/287"), (some "443/156/249/392/257/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/308/428/308"), (some "443/156/249/392/257/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/308/428/322"), (some "443/156/249/392/257/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/335/428/0"), (some "443/156/249/392/287/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/335/428/257"), (some "443/156/249/392/287/402"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/335/428/152"), (some "443/156/249/392/308/396"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/335/428/287"), (some "443/156/249/392/308/396"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/335/428/308"), (some "443/156/249/392/308/396"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/335/428/335"), (some "443/156/249/392/308/396"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/335/428/352"), (some "443/156/249/392/308/396"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/0"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/257"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/287"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/308"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/322"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/335"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/369/428/369"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/1/152"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/153"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/179"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/192"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/204"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/217"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/232"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/240/0"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/240/287"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/245"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/250"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/369/428/254"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/258"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/261"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/266"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/271"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/272"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/275"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/279"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/283"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/285"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/288"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/291"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/369/428/294"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/296"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/297"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/298"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/300"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/304"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/305"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/306"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/309"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/310"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/311"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/312"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/369/428/314"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/315"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/317"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/318"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/320"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/321"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/323"), (some "443/156/249/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/0"), (some "443/156/249/392/287/404"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/331"), (some "443/156/249/392/308/398"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/333"), (some "443/156/249/392/308/398"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/334"), (some "443/156/249/392/308/398"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/340"), (some "443/156/249/392/352/398"), (some ⟨2014, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/369/428/341"), (some "443/156/249/392/352/398"), (some ⟨2014, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/342"), (some "443/156/249/392/352/398"), (some ⟨2014, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/343"), (some "443/156/249/392/352/398"), (some ⟨2014, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/122"), (some "443/157/280/392/287/389"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/280/392/287/389", ⟨2015, 4, 6, by decide +kernel⟩, ⟨["442/156/192/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "442/156/192/436/305"), (some "443/157/280/392/152/0/389"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/280/392/152/0/389", ⟨2015, 3, 1, by decide +kernel⟩, ⟨["442/156/192/436/305"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/192/436/306"), (some "443/157/280/392/152/0/394"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/309"), (some "443/157/280/392/152/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/310"), (some "443/157/280/392/152/0/398"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/311"), (some "443/157/280/392/152/0/400"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/312"), (some "443/157/280/392/152/0/404"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/314/0"), (some "443/157/280/392/152/0/406"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/314/352"), (some "443/157/280/392/152/0/406"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/436/315"), (some "443/157/280/392/152/0/408"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/280/392/152/0/408", ⟨2015, 3, 1, by decide +kernel⟩, ⟨["442/156/192/436/315"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/192/436/318"), (some "443/157/280/392/152/152"), (some ⟨2015, 3, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/280/392/152/152", ⟨2015, 3, 2, by decide +kernel⟩, ⟨["442/156/192/436/318"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/192/436/320"), (some "443/157/280/392/152/0/413"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/280/392/152/0/413", ⟨2015, 3, 1, by decide +kernel⟩, ⟨["442/156/192/436/320"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/192/436/329"), (some "443/157/280/392/287/394"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/280/392/287/394", ⟨2015, 4, 6, by decide +kernel⟩, ⟨["442/156/192/436/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "442/156/192/436/340/322"), (some "443/157/280/392/152/0/415"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/280/392/152/0/415", ⟨2015, 3, 1, by decide +kernel⟩, ⟨["442/156/192/436/340/322"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/192/436/340/322"), (some "443/157/280/392/257/389"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/280/392/257/389", ⟨2015, 3, 1, by decide +kernel⟩, ⟨["442/156/192/436/340/322"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/192/435/287/428/0"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/152"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/257"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/287"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/308"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/322"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
