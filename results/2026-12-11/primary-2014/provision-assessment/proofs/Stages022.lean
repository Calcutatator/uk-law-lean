import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/18/436/312/257"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/436/317"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/435/0"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/435/257/428/0"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/435/257/428/152"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/435/257/428/271"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/435/257/428/272/406"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/435/257/428/283"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/18/435/287"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/257"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/287"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/308"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/32/436/322"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/335"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/352/0"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/352/287"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/352/308"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/352/152"), (some "437/158/258/392/287"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"437/158/258/392/287", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["393/156/32/436/352/152", "393/156/32/436/352/257", "393/156/32/436/369", "393/156/32/436/217", "393/156/32/436/232"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "393/156/32/436/352/257"), (some "437/158/258/392/287"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"437/158/258/392/287", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["393/156/32/436/352/152", "393/156/32/436/352/257", "393/156/32/436/369", "393/156/32/436/217", "393/156/32/436/232"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "393/156/32/436/369"), (some "437/158/258/392/287"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"437/158/258/392/287", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["393/156/32/436/352/152", "393/156/32/436/352/257", "393/156/32/436/369", "393/156/32/436/217", "393/156/32/436/232"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "393/156/32/436/18"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/32"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/64"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/32/436/78/308/394/410"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/90"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/105"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/122"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/137"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/179"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/192"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/204"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/217"), (some "437/158/258/392/287"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"437/158/258/392/287", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["393/156/32/436/352/152", "393/156/32/436/352/257", "393/156/32/436/369", "393/156/32/436/217", "393/156/32/436/232"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "393/156/32/436/232"), (some "437/158/258/392/287"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"437/158/258/392/287", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["393/156/32/436/352/152", "393/156/32/436/352/257", "393/156/32/436/369", "393/156/32/436/217", "393/156/32/436/232"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "393/156/32/436/245"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/250"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/32/436/258"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/261"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/265"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/266"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/271"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/272"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/275"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/279"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/283"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/285"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/288"), (some "437/158/258/392/257"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/1"), (some "437/157/292/392/257"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/157/292/392/257", ⟨2016, 1, 11, by decide +kernel⟩, ⟨["393/156/32/436/1", "393/156/32/436/52", "393/156/32/436/153", "393/156/32/436/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 11, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/32/436/52"), (some "437/157/292/392/257"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/157/292/392/257", ⟨2016, 1, 11, by decide +kernel⟩, ⟨["393/156/32/436/1", "393/156/32/436/52", "393/156/32/436/153", "393/156/32/436/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 11, by decide +kernel⟩], 1),
  (⟨(some "393/156/32/436/153"), (some "437/157/292/392/257"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/157/292/392/257", ⟨2016, 1, 11, by decide +kernel⟩, ⟨["393/156/32/436/1", "393/156/32/436/52", "393/156/32/436/153", "393/156/32/436/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 11, by decide +kernel⟩], 1),
  (⟨(some "393/156/32/436/240"), (some "437/157/292/392/257"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/157/292/392/257", ⟨2016, 1, 11, by decide +kernel⟩, ⟨["393/156/32/436/1", "393/156/32/436/52", "393/156/32/436/153", "393/156/32/436/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 11, by decide +kernel⟩], 1),
  (⟨(some "393/156/32/436/0"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/152"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/78/308/394/410"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/78/335"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/436/254"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/0"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/152"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/257"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/287"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/32/435/428/308"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/322"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/335"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/352"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/369"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/1"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/18"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/32"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/52"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/64"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/78"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/90"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/32/435/428/105"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/122"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/137"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/153"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/179"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/192"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/204"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/217"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/232"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/240"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/245"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/250"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/32/435/428/254"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/258"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/261"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/265"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/266"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/271"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/272"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/275"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/279"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/283"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/285"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/32/435/428/288"), (some "437/157/267/392/257"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
