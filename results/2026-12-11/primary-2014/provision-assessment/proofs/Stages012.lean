import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/435/257/428/153"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/179"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/192"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/204"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/217"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/232"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/240"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/245"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/250"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/254"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/258"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "393/156/0/436/369"), (some "437/165/192/392/152"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/165/192/392/152", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["393/156/0/436/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/0/436/308"), (some "437/164/285/392/152"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/164/285/392/152", ⟨2021, 2, 24, by decide +kernel⟩, ⟨["393/156/0/436/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "393/156/0/436/204/0"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/204/152"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/204/257"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/204/287"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/204/308"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/204/322"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/204/335"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/204/64"), (some "437/163/289/392/152/389"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/163/289/392/152/389", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "393/156/0/436/232"), (some "437/163/289/392/152/394"), (some ⟨2021, 2, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"437/163/289/392/152/394", ⟨2021, 2, 10, by decide +kernel⟩, ⟨["393/156/0/436/232"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "393/156/0/436/232"), (some "437/163/212/392/152"), (some ⟨2020, 8, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/240"), (some "437/161/251/392/152"), (some ⟨2019, 11, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/0/436/179"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/192"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/287"), (some "437/157/154/392/152/0"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/157/154/392/152/0", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["393/156/0/436/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/0/436/335"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/1"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/18"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/32"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/52"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/64"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/78"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/90"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/105"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/0/436/122"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/137"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/153"), none, (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/0"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/152"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/257"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "393/156/0/436/322/335/389"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/394"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/396"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/398"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/400"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/0/436/322/335/402"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/404"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/406"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/408"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322/335/413"), none, (some ⟨2015, 1, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/258"), (some "437/156/28/392/257"), (some ⟨2014, 7, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/261/152"), (some "437/156/28/392/152"), (some ⟨2014, 5, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/261/152"), (some "437/156/28/392/257"), (some ⟨2014, 7, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/152"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/322"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/352"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/0"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/0/436/204/152"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/257"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/287"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/308"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/322"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/352"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/369"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/1"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/18"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/32"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/204/52"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/240"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/0/436/245"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/250"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/0/436/254"), none, (some ⟨2014, 8, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/0"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/152"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/257"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/287"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/308"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/322"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/335"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/352"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/369"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/152/436/1"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/32"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/52"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/64"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/78"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/90"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/105"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/179"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/217"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/240"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/245"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/152/436/250"), (some "437/157/17/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
