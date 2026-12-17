import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/152/428/152"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/152/428/257"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/152/428/287"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/152/428/308"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/152/428/322"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/152/428/335"), (some "423/156/38/392/152/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/0"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/152"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/257"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/287"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/308"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/322"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/257/428/335"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/352"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/369"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/1"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/18"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/32"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/52"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/64"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/257/428/78"), (some "423/156/38/392/152/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/257"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/287"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/308"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/287/428/322"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/335"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/352"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/369"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/1"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/18"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/32"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/52"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/105"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/137"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/153"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/179"), (some "423/157/257/392/287/0/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/287/428/0"), (some "423/156/38/392/287/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/152"), (some "423/156/38/392/287/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/64"), (some "423/156/38/392/287/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/78"), (some "423/156/38/392/287/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/90"), (some "423/156/38/392/287/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/287/428/122"), (some "423/156/38/392/287/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/308/428/0"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/308/428/152"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/308/428/257"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/308/428/287"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/308/428/308"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/308/428/322"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/308/428/335"), (some "423/156/38/392/152/0/408"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/322/428/0"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/322/428/152"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/322/428/257"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/322/428/287"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/322/428/308"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/322/428/322"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/322/428/335"), (some "423/156/38/392/152/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/335/428/0"), (some "423/156/38/392/152/0/415"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/335/428/152"), (some "423/156/38/392/152/0/415"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/335/428/257"), (some "423/156/38/392/152/0/415"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/335/428/287"), (some "423/156/38/392/152/0/415"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/335/428/308"), (some "423/156/38/392/152/0/415"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/0"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/152"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/257"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/287"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/308"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/322"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/335"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/352"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/369"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/1"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/18"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/352/428/32"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/52"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/64"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/78"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/90"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/105"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/122"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/137"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/153"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/179"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/192"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/204"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/152/435/352/428/217"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/152/435/352/428/232"), (some "423/156/38/392/152/0/432"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/257"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/287"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/308"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/322"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/335"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/352"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/369"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/287/436/1"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
