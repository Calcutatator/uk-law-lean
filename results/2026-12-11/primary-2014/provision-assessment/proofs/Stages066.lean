import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/436/271"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/272"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/275"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/283"), (some "443/156/263/392/257/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/398", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/283", "442/156/153/436/285"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/285"), (some "443/156/263/392/257/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/398", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/283", "442/156/153/436/285"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/296"), (some "443/156/263/392/257/400"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/400", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/296"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/435/287/428/1/152"), (some "443/156/263/392/257/402"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/402", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/435/287/428/1/152", "442/156/153/435/287/428/1/257", "442/156/153/435/287/428/1/287", "442/156/153/435/287/428/1/308", "442/156/153/435/287/428/1/322"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/435/287/428/1/257"), (some "443/156/263/392/257/402"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/402", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/435/287/428/1/152", "442/156/153/435/287/428/1/257", "442/156/153/435/287/428/1/287", "442/156/153/435/287/428/1/308", "442/156/153/435/287/428/1/322"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/435/287/428/1/287"), (some "443/156/263/392/257/402"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/402", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/435/287/428/1/152", "442/156/153/435/287/428/1/257", "442/156/153/435/287/428/1/287", "442/156/153/435/287/428/1/308", "442/156/153/435/287/428/1/322"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/435/287/428/1/308"), (some "443/156/263/392/257/402"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/402", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/435/287/428/1/152", "442/156/153/435/287/428/1/257", "442/156/153/435/287/428/1/287", "442/156/153/435/287/428/1/308", "442/156/153/435/287/428/1/322"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/435/287/428/1/322"), (some "443/156/263/392/257/402"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/402", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/435/287/428/1/152", "442/156/153/435/287/428/1/257", "442/156/153/435/287/428/1/287", "442/156/153/435/287/428/1/308", "442/156/153/435/287/428/1/322"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨none, (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 2)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/435/308/428/0/0/396"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/152/0"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/152/152"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/152/257"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/152/287"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/257"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/287"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/308"), (some "443/156/263/392/257/404"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/52"), (some "443/156/116/392/257/389"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/64"), (some "443/156/116/392/287/389"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/78"), (some "443/156/116/392/287/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/90"), (some "443/156/116/392/287/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/436/105"), (some "443/156/116/392/287/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/122"), (some "443/156/116/392/287/400"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/137/0"), (some "443/156/116/392/257/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/137/287"), (some "443/156/116/392/257/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/153"), (some "443/156/116/392/287/402"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/179"), (some "443/156/116/392/287/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/204"), (some "443/156/116/392/287/406"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/217"), (some "443/156/116/392/287/408"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/232"), (some "443/156/116/392/287/413"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/245"), (some "443/156/116/392/287/415"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/250"), (some "443/156/116/392/287/417"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/254"), (some "443/156/116/392/287/419"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/436/258"), (some "443/156/116/392/287/421"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/261"), (some "443/156/116/392/287/425"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/265"), (some "443/156/116/392/287/427"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/266"), (some "443/156/116/392/287/431"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/272"), (some "443/156/116/392/287/432"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/279"), (some "443/156/116/392/257/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/283"), (some "443/156/116/392/287/434"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/288"), (some "443/156/116/392/257/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/291"), (some "443/156/116/392/257/400"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/294"), (some "443/156/116/392/257/402"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/296"), (some "443/156/116/392/287/438"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/297"), (some "443/156/213/392/287/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/389", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/297"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/436/298"), (some "443/156/213/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/298", "442/156/153/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/300"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/304"), (some "443/156/213/392/287/396"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/396", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/304"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/305"), (some "443/156/213/392/287/398"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/398", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/305"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/435/287/428/137/394"), (some "443/157/350/392/257"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/153/394"), (some "443/157/350/392/257"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/179/394"), (some "443/157/350/392/257"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/0"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/152"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/257"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/287"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/308"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/435/287/428/322"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/335"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/352"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/369"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/1/0"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/1/335"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/18"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/32"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/52"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/64"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/78"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/90"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/435/287/428/105"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/122"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/137/389"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/153/389"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/287/428/179/389"), (some "443/156/116/392/257/404"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/308/428/0/0/396"), (some "443/156/116/392/287/439"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/322/428/0"), (some "443/156/213/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/298", "442/156/153/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/435/322/428/152"), (some "443/156/213/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/298", "442/156/153/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/435/322/428/257"), (some "443/156/213/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/298", "442/156/153/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/435/322/428/287"), (some "443/156/213/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/298", "442/156/153/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/435/322/428/308"), (some "443/156/213/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/213/392/287/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/153/436/298", "442/156/153/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/435/335/428/0"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/435/335/428/152"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/257"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/287"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/308"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/322"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/335"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/352"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/369"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/1"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/18"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/435/335/428/32"), (some "443/156/213/392/257"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/0"), (some "449/159/50/392/257/396"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
