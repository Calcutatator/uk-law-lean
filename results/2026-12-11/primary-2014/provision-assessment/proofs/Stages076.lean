import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/372/0"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/152"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/257"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/287"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/308"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/322"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/335"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/352"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/372/369"), (some "443/156/109/392/287"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/388/392/152/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨none, (some "443/156/109/392/257/257/389"), (some ⟨2014, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/204/436/376"), (some "443/157/388/392/152/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/378/322"), (some "443/157/388/392/152/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/378/322"), (some "443/156/229/392/287/0/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/381"), (some "443/156/229/392/257/402"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/257/402", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/204/436/381"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/383/0"), (some "443/156/264/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/383/257"), (some "443/156/264/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/383/152"), (some "443/156/264/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/383/287"), (some "443/156/264/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/383/152"), (some "443/156/229/392/287/0/402"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/384/335"), (some "443/156/229/392/287/152/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/287/152/389", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/204/436/384/335"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/385"), (some "443/156/264/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/387"), (some "443/156/264/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/2"), (some "443/156/264/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/6"), (some "443/156/264/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/8"), (some "443/156/264/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/9"), (some "443/156/264/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/264/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/264/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/229/392/287/0/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/204/436/10/64"), (some "443/156/229/392/287/0/404"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/11/0"), (some "443/156/264/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/11/287"), (some "443/156/264/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/11/0"), (some "443/156/229/392/287/0/396"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/11/287"), (some "443/156/229/392/287/0/396"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/11/152"), (some "443/156/264/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/11/257"), (some "443/156/264/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/12"), (some "443/156/264/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/14"), (some "443/156/264/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/15"), (some "443/156/264/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/17"), (some "443/156/229/392/308/389"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/17/152"), (some "443/156/109/392/257/257/394"), (some ⟨2014, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/17/287"), (some "443/156/229/392/287/0/398"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/19"), (some "443/156/229/392/308/394"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/394", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/20"), (some "443/156/229/392/308/396"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/396", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/22"), (some "443/156/229/392/308/398"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/398", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/23"), (some "443/156/229/392/308/400"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/400", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/23"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/25"), (some "443/156/229/392/308/402"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/402", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/25"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/26"), (some "443/156/229/392/308/404"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/404", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/26"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/27"), (some "443/156/229/392/308/406"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/406", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/27"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/28"), (some "443/156/229/392/308/408"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/408", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/28"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/29"), (some "443/156/229/392/287/152/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/287/152/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/204/436/29"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/31"), (some "443/156/264/392/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/31"), (some "443/156/229/392/287/0/400"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/31"), (some "443/156/229/392/308/413"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/33"), (some "443/156/109/392/257/152/396"), (some ⟨2014, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/109/392/257/152/396", ⟨2014, 7, 15, by decide +kernel⟩, ⟨["442/156/204/436/33"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 15, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/34"), (some "443/156/229/392/322"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/322", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/204/436/34"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/436/36/0"), (some "443/156/229/392/308/415"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/36/0"), (some "443/156/109/392/257/152/398"), (some ⟨2014, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/36/152"), (some "443/156/109/392/257/152/398"), (some ⟨2014, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/36/257"), (some "443/156/109/392/257/152/398"), (some ⟨2014, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/36/287"), (some "443/156/229/392/308/417"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/229/392/308/417", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/436/36/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/204/435/0/428/152/152"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/257"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/287"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/308"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/322"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/335"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/352"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/52"), (some "443/158/302/392/152/396"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/0/0"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/0/152"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/435/0/428/0/257"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/0/287"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/0/308"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/0/322"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/0/335"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/0"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/369"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/152/1"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "442/156/204/435/0/428/257/287"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/287/0"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/287/152"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/435/0/428/287/257"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/287/287"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/287/308"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/287/322"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/0"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/152"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/257"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/287"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/308"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/322"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/335"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/0/428/308/352"), (some "443/157/388/392/152/450/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
