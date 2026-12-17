import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/125/0"), (some "443/157/281/392/257/389"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/157/281/392/287/394"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/157/281/392/308/396"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "449/156/252/392/152/402"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/239/392/152/402"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/239/392/257/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/225/392/257/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/183/392/152/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/183/392/257/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/183/392/287/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/140/392/152/434"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "449/156/41/392/152/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/125/0"), (some "443/156/380/392/152/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/156/327/392/257/394"), (some ⟨2014, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/0/428/0"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/152"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/257"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/287"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/308"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/322"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/335"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/352"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/0/428/369"), (some "443/157/281/392/287/396"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/396", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/152/428/0"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/152"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/257"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/287"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/308"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/322"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/335"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/352"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/369"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/1"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/18"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/32"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/152/428/52"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/64"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/152/428/78"), (some "443/157/281/392/287/398"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/398", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/257"), (some "449/156/252/392/152/389"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/257"), (some "443/156/239/392/152/404"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/322"), (some "443/156/239/392/257/402"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/335"), (some "443/156/239/392/257/402"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/0"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/152"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/257"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/287"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/308"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/287/428/352"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/287/428/369"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/308/428/0"), (some "443/157/281/392/152/400"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/400", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/308/428/152"), (some "443/157/281/392/152/400"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/400", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/308/428/257"), (some "443/157/281/392/152/400"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/152/400", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/308/428/287"), (some "443/157/281/392/152/400"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/400", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/308/428/308"), (some "443/157/281/392/152/400"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/152/400", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/308/428/322"), (some "443/157/281/392/152/400"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/400", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/308/428/335"), (some "443/157/281/392/152/400"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/400", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/0"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/152"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/257"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/322/428/287"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/308"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/322"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/335"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/352"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/369"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/1"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/322/428/18"), (some "443/157/281/392/152/402"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/402", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/335"), (some "443/157/281/392/287/400"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/287/400", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/435/335"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/435/335"), (some "443/156/183/392/152/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"443/156/183/392/152/394", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/55"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/352/428/0"), (some "443/156/327/392/152"), (some ⟨2014, 3, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/352/428/152"), (some "443/156/327/392/152"), (some ⟨2014, 3, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/352/428/257"), (some "443/156/327/392/152"), (some ⟨2014, 3, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/352/428/287"), (some "443/156/327/392/152"), (some ⟨2014, 3, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/352/428/308"), (some "443/156/327/392/152"), (some ⟨2014, 3, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/352/428/322"), (some "443/156/327/392/152"), (some ⟨2014, 3, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/0/0"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/0/257"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/0/152"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/152"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/257"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/287"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/308"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/322"), (some "443/156/140/392/257/394"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/369/428/335/0"), (some "443/156/140/392/287"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/335/257"), (some "443/156/140/392/287"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/335/152"), (some "443/156/140/392/287"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/0/0"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/0/257"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/335/0"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/335/257"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/369/428/352"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/1/428/0"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/1/428/152"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/1/428/257"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/1/428/287"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
