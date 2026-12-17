import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/287/428/335"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/352"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/369"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/1"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/18"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/32"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/52"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/64"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/78"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/90"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/105"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/122"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/287/428/137"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/153"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/179"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/192"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/204"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/217"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/232"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/240"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/245"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/250"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/287/428/254"), (some "443/157/280/392/152/0/402"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/330"), (some "443/157/280/392/152/0/417"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/280/392/152/0/417", ⟨2015, 3, 1, by decide +kernel⟩, ⟨["442/156/192/435/369/428/330"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/369/428/137"), (some "443/157/280/392/257/394"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/280/392/257/394", ⟨2015, 3, 1, by decide +kernel⟩, ⟨["442/156/192/435/369/428/137"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/192/436/204/322"), (some "443/166/35/392/152/389"), (some ⟨2023, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/232/308"), (some "443/166/35/392/152/394"), (some ⟨2023, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/340/322"), (some "443/164/346/433/152/389"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/105"), (some "443/164/346/433/152/394"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/369/428/122"), (some "443/164/346/433/152/396"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/152"), (some "443/156/127/392/257/389"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/257"), (some "443/156/127/392/257/394"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/287"), (some "443/156/127/392/257/396"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/308"), (some "443/156/127/392/257/398"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/322"), (some "443/156/127/392/257/400"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/335/0"), (some "443/156/127/392/257/402"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/436/335/152"), (some "443/156/127/392/257/402"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/335/308"), (some "443/156/127/392/257/402"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/352"), (some "443/156/127/392/257/404"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/369"), (some "443/156/127/392/257/406"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/1"), (some "443/156/127/392/257/408"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/18"), (some "443/156/127/392/257/413"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/32"), (some "443/156/127/392/257/415"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/52"), (some "443/156/127/392/257/417"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/64"), (some "443/156/127/392/257/419"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/105/0"), (some "443/156/127/392/257/421"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/105/257"), (some "443/156/127/392/257/421"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/137"), (some "443/156/127/392/257/425"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/436/153"), (some "443/158/18/392/152/389"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/179"), (some "443/158/18/392/152/394"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/192"), (some "443/158/18/392/152/396"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/204"), (some "443/158/18/392/152/398"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/217"), (some "443/158/18/392/152/400"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/232"), (some "443/158/18/392/152/402"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/240"), (some "443/158/18/392/152/404"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/245"), (some "443/158/18/392/152/406"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/250"), (some "443/158/18/392/152/408"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/254"), (some "443/158/18/392/152/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/258"), (some "443/158/18/392/152/415"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/261"), (some "443/158/18/392/152/417"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/436/285"), (some "443/157/364/392/152/389"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/364/392/152/389", ⟨2015, 4, 6, by decide +kernel⟩, ⟨["442/156/192/436/285"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "442/156/192/436/288"), (some "443/156/145/392/152"), (some ⟨2014, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/291"), (some "443/156/127/392/152/389"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/294"), (some "443/156/127/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/296"), (some "443/156/127/392/152/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/297"), (some "443/156/127/392/257/427"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/298"), (some "443/156/127/392/257/431"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/300"), (some "443/156/127/392/152/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/304"), (some "443/156/127/392/152/400"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/326"), (some "443/156/127/392/257/432"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/328"), (some "443/156/127/392/257/434"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/330"), (some "443/156/127/392/257/438"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/436/331"), (some "443/156/127/392/257/439"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/336"), (some "443/156/127/392/257/444"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/337"), (some "443/156/127/392/257/448"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/340/322"), (some "443/157/364/392/152/394"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/364/392/152/394", ⟨2015, 4, 6, by decide +kernel⟩, ⟨["442/156/192/436/340/322"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/192/436/340/322"), (some "443/156/127/392/152/402"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/436/340/322"), (some "443/156/127/392/257/450"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/0/428/0"), (some "443/156/127/392/257/464"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/0/428/152"), (some "443/156/127/392/257/464"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/0/428/257"), (some "443/156/127/392/257/464"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/0/428/287"), (some "443/156/127/392/257/464"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/0/428/308"), (some "443/156/127/392/257/464"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/152/428/0"), (some "443/156/127/392/257/465"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/192/435/152/428/152"), (some "443/156/127/392/257/465"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/152/428/257"), (some "443/156/127/392/257/465"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/152/428/287"), (some "443/156/127/392/257/465"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/152/428/308"), (some "443/156/127/392/257/465"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/0"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/152"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/257"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/287"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/308"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/322"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/335"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/192/435/257/428/352"), (some "443/158/18/392/152/419"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
