import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/2/0"), (some "443/156/380/392/152/394"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/2/152"), (some "449/156/252/392/152/400"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/2/257"), (some "449/156/252/392/152/400"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/2/152"), (some "443/156/239/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/2/257"), (some "443/156/239/392/152/400"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/6"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/8"), (some "443/156/239/392/257/398"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/9"), (some "443/156/239/392/257/398"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/239/392/257/398"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/239/392/257/398"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/32/436/10/52"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/11"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/12"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/14"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/15"), (some "443/156/380/392/322/389"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/17"), (some "443/156/380/392/322/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/19"), (some "443/156/380/392/322/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/20"), (some "443/156/380/392/322/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/22"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/23"), (some "443/157/281/392/152/389"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/389", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/436/23"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/25"), (some "443/157/281/392/152/394"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/152/394", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/436/25"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/26"), (some "443/157/281/392/152/396"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/157/281/392/152/396", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/436/26"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/27"), (some "443/156/183/392/152/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/183/392/152/389", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/27", "442/156/32/436/28", "442/156/32/436/29"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/28"), (some "443/156/183/392/152/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/183/392/152/389", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/27", "442/156/32/436/28", "442/156/32/436/29"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/29"), (some "443/156/183/392/152/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/183/392/152/389", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/27", "442/156/32/436/28", "442/156/32/436/29"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/31"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/33"), (some "443/156/380/392/308/389"), (some ⟨2014, 6, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/34"), (some "443/156/380/392/308/394"), (some ⟨2014, 6, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/36"), (some "437/156/194/392/152"), (some ⟨2014, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/156/194/392/152", ⟨2014, 9, 30, by decide +kernel⟩, ⟨["442/156/32/436/36"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/38"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/40"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/43"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/44"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/46"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/48"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/51"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/53"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/54"), (some "443/166/357/392/152/389"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/166/357/392/152/389", ⟨2023, 8, 17, by decide +kernel⟩, ⟨["442/156/32/436/54"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/54"), (some "443/156/183/392/287/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/156/183/392/287/389", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/54"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/55"), (some "443/156/183/392/152/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"443/156/183/392/152/394", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/55"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/56/0"), (some "443/156/183/392/152/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/183/392/152/396", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/56/0", "442/156/32/436/56/152", "442/156/32/436/56/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/56/152"), (some "443/156/183/392/152/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/183/392/152/396", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/56/0", "442/156/32/436/56/152", "442/156/32/436/56/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/56/287"), (some "443/156/183/392/152/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/183/392/152/396", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/56/0", "442/156/32/436/56/152", "442/156/32/436/56/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/56/257"), (some "443/166/357/392/152/394"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/166/357/392/152/394", ⟨2023, 8, 17, by decide +kernel⟩, ⟨["442/156/32/436/56/257", "442/156/32/436/56/308"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/56/308"), (some "443/166/357/392/152/394"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/166/357/392/152/394", ⟨2023, 8, 17, by decide +kernel⟩, ⟨["442/156/32/436/56/257", "442/156/32/436/56/308"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/56/257"), (some "443/156/183/392/257/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"443/156/183/392/257/389", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/56/257"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/56/308"), (some "443/156/183/392/287/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/156/183/392/287/394", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/56/308"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/57"), (some "443/156/183/392/152/398"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"443/156/183/392/152/398", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/436/57"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/58"), (some "443/157/281/392/308/389"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/157/281/392/308/389", ⟨2015, 4, 8, by decide +kernel⟩, ⟨["442/156/32/436/58"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/59"), (some "443/156/225/392/257/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/225/392/257/389", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/32/436/59", "442/156/32/436/62", "442/156/32/436/63"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/61"), (some "443/157/281/392/308/394"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/308/394", ⟨2015, 4, 8, by decide +kernel⟩, ⟨["442/156/32/436/61"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/62"), (some "443/156/225/392/257/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/225/392/257/389", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/32/436/59", "442/156/32/436/62", "442/156/32/436/63"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/63"), (some "443/156/225/392/257/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/225/392/257/389", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/32/436/59", "442/156/32/436/62", "442/156/32/436/63"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/65"), (some "443/156/140/392/152/389"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/140/392/152/389", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/66"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/67"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/68"), (some "443/156/327/392/257/389"), (some ⟨2014, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/327/392/257/389", ⟨2014, 3, 20, by decide +kernel⟩, ⟨["442/156/32/436/68"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/69"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/70"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/71"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/73"), (some "443/156/327/392/152"), (some ⟨2014, 3, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/76"), (some "443/156/140/392/257/389"), (some ⟨2014, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/76"), (some "443/156/140/392/287"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/76"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/77"), (some "443/156/37/392/152"), (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/37/392/152", ⟨2014, 6, 2, by decide +kernel⟩, ⟨["442/156/32/436/77"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 6, 2, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/81"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/82"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/83"), (some "443/159/7/392/152"), (some ⟨2017, 10, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/159/7/392/152", ⟨2017, 10, 25, by decide +kernel⟩, ⟨["442/156/32/436/83"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 25, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/84"), (some "443/156/140/392/152/394"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/394", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/84"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/85"), (some "443/156/140/392/152/396"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/396", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/85"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/86"), (some "443/156/140/392/152/398"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/398", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/86"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/87"), (some "443/156/140/392/152/400"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/400", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/87"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/88"), (some "443/156/140/392/152/402"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/402", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/91"), (some "443/157/386/392/152/389"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/389", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/436/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/93"), (some "443/156/140/392/152/404"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/404", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/94"), (some "443/156/140/392/152/406"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/406", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/94"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/95"), (some "443/156/140/392/152/408"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/156/140/392/152/408", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/95"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/96"), (some "443/156/140/392/152/413"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/156/140/392/152/413", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/96"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/98"), (some "443/156/140/392/152/415"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/415", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/98"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/99"), (some "443/156/140/392/152/417"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/140/392/152/417", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/100"), (some "443/156/140/392/152/419"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/419", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/100"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/102"), (some "443/164/313/392/257"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/164/313/392/257", ⟨2021, 5, 1, by decide +kernel⟩, ⟨["442/156/32/436/102"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2021, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/104"), (some "443/156/140/392/152/421"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/421", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/104"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/106"), (some "443/156/140/392/152/425"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/140/392/152/425", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/108"), (some "443/156/140/392/152/427"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/140/392/152/427", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/111"), (some "443/156/140/392/152/431"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"443/156/140/392/152/431", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/111"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/112"), (some "443/156/140/392/152/432"), (some ⟨2014, 7, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"443/156/140/392/152/432", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/436/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 21, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/113"), (some "443/156/225/392/287"), (some ⟨2014, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/156/225/392/287", ⟨2014, 10, 6, by decide +kernel⟩, ⟨["442/156/32/436/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/117"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/119"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/121"), (some "443/156/380/392/287"), (some ⟨2014, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/166/357/392/152/396"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/164/3/392/257/389"), (some ⟨2021, 9, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), none, (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/125/0"), (some "443/157/281/392/152/398"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
