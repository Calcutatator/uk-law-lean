import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/257/435/152/428/64"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/78"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/90"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/105"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/122"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/137"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/153"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/179"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/192"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/204"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/217"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/232"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/257/435/152/428/240"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/245"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/250"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/254"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/258"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/261"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/265"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/266"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/152/428/271"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/322"), (some "437/157/311/392/152/152"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/152"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/257"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/257/435/257/428/287"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/308"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/335"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/352/0"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/352/152"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/369"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/18/0"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/18/152"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/18/257"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/32"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/52"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/64"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/257/435/257/428/78"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/90"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/105"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/122"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/137"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/153"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/179"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/192"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/204"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/232"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/240"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/245"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/257/435/257/428/250"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/254"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/258"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/261"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/265"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/266"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/271"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/272"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/275"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/279"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/283"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/285"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/257/435/257/428/288"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/291"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/294"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/296"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/297"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/257/435/257/428/18/287"), (some "437/156/91/392/152/257"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "393/156/308/436/217/0"), none, (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/0"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/152"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/257"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 6)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 18 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/308/436/308"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/322"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/352"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "393/156/308/436/32/152/389"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/52/0"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/78"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/90"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/217/0"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/217/52"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/217/78"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/240"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/308/436/254"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/261"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/0/428/0/0"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/0/428/0/287"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/0/428/0/152"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/0/428/0/257"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/0/428/152"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/0"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/152"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/257"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/287"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/308"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
