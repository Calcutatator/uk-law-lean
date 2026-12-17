import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/352/435/308/428/1"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/308/428/18"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/308/428/32"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/308/428/52"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/152"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/257"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/287"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/308"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/322"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/335"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/352"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/352/435/322/428/369"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/322/428/1"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/152"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/257"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/287"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/308"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/322"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/335"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/352"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/369"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/1"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/352/435/335/428/18"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/32"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/52"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/64"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/78"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/90"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/105"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/122"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/137"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/153"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/335/428/179"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/352/428/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/352/435/352/428/152"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/352/428/257"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/369/428/152"), (some "423/157/250/392/152/396"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/369/428/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/369/428/287"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/369/428/308"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/369/428/322"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/369/428/335"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/369/428/352"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/352/435/1"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/0"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/152"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/369/436/257"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/287"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/308"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/322"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/335"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/352"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/369"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/1"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/18"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/32"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/52"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/64"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/369/436/78"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/90"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/105"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/122"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/137"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/153"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/179"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/192"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/204"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/217"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/232"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/240"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/369/436/245"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/250"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/436/254"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/435/428/0"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/435/428/152"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/435/428/257"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/435/428/287"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/369/435/428/308"), (some "423/158/44/392/152"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/335"), (some "423/157/274/392/152/389"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"423/157/274/392/152/389", ⟨2015, 11, 1, by decide +kernel⟩, ⟨["422/156/18/436/335"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "422/156/18/436/352"), (some "423/157/274/392/152/394"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"423/157/274/392/152/394", ⟨2015, 11, 1, by decide +kernel⟩, ⟨["422/156/18/436/352"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "422/156/18/436/18"), (some "423/157/274/392/152/396"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"423/157/274/392/152/396", ⟨2015, 11, 1, by decide +kernel⟩, ⟨["422/156/18/436/18"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "422/156/18/435/257"), (some "423/157/274/392/152/398"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/18/436/0"), (some "423/157/142/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "423/157/142/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "423/157/142/392/257"), (some ⟨2015, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"423/157/142/392/257", ⟨2015, 4, 2, by decide +kernel⟩, ⟨["422/156/18/436/152/152"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "422/156/18/436/152/257"), (some "423/157/142/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/152/287"), (some "423/157/142/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/152/308"), (some "423/157/142/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/257"), (some "423/157/142/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/287"), (some "423/157/142/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/308"), (some "423/157/142/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/322"), (some "423/157/142/392/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/436/18"), (some "423/157/142/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/0"), (some "423/157/142/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
