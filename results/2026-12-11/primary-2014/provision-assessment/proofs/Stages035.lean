import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/137/435/257/428/137"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/153"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/179"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/192"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/204"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/217"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/232"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/240"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/245"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/257/428/250"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/287/428/0"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/287/428/152"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/137/435/287/428/257"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/287/428/287"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/287/428/308"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/308/428/0"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/308/428/152"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/308/428/257"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/308/428/287"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/308/428/308"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/308/428/322"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/322/428/0/389"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/322/428/152/394"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/322/428/257/394"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/137/435/322/428/287/394"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "393/156/137/435/322/428/322/394"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/322/428/0/394"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/322/428/152/389"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/322/428/257/389"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/137/435/322/428/287/389"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "393/156/137/435/322/428/322/389"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/0"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/152"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/257"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/436/287"), (some "423/157/257/392/152/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/287"), (some "423/156/38/392/257"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/308"), (some "423/157/257/392/152/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/308"), (some "423/156/38/392/257"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/322"), (some "423/157/257/392/152/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/322"), (some "423/156/38/392/257"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/335"), (some "423/157/257/392/152/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/335"), (some "423/156/38/392/257"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/352"), (some "423/156/38/392/152/0/398"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "423/156/38/392/152/0/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "422/156/152/436/369/287/389"), (some "423/156/38/392/335"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/1"), (some "423/156/38/392/152/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/436/18/0"), (some "423/157/257/392/152/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/308"), (some "423/157/257/392/152/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/322"), (some "423/157/257/392/152/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/152"), (some "423/157/257/392/152/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/257"), (some "423/157/257/392/152/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/287"), (some "423/157/257/392/152/152/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/152"), (some "423/156/38/392/287/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/257"), (some "423/156/38/392/287/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/18/287"), (some "423/156/38/392/287/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/32/0"), (some "423/157/257/392/152/152/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/32/322"), (some "423/157/257/392/152/152/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/32/335"), (some "423/157/257/392/152/152/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/436/32/1"), (some "423/157/257/392/152/152/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "423/157/257/392/152/152/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "423/156/38/392/287/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "422/156/152/436/52"), (some "423/156/38/392/322"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/64"), (some "423/156/38/392/152/0/404"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/78"), (some "423/157/257/392/257/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/90"), (some "423/157/257/392/257/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/90"), (some "423/156/38/392/287/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/105/0"), (some "423/157/257/392/287/0/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/105/0"), (some "423/156/38/392/287/398"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/105/152"), (some "423/156/38/392/152/0/406"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/105/257"), (some "423/156/38/392/152/0/406"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/436/105/287"), (some "423/156/38/392/152/0/406"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/105/308"), (some "423/156/38/392/152/0/406"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/122"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/137"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/153"), (some "423/156/38/392/152/0/415"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/179"), (some "423/156/38/392/152/0/417"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/192"), (some "423/156/38/392/152/0/419"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/204"), (some "423/156/38/392/152/0/421"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/217"), (some "423/156/38/392/152/0/425"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/232"), (some "423/156/38/392/152/0/427"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/240"), (some "423/156/38/392/152/0/431"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/245"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/436/250"), (some "423/156/38/392/308"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/261"), (some "423/157/257/392/308/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/265"), (some "423/157/257/392/308/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/436/266"), (some "423/157/257/392/308/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/0/428/0"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/0/428/152"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/0/428/257"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/0/428/287"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/0/428/308"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/0/428/322"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/0/428/335"), (some "423/156/38/392/152/0/389"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/152/428/0"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
