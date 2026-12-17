import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/308/435/152/428/322"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/335"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/352"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/369/152/394"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/1"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/18"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/32"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/52"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/64"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/78"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/90"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/105"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/308/435/152/428/122"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/137"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/192"), (some "437/156/34/392/152/398"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/204"), (some "437/156/34/392/152/400"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/245"), (some "437/156/34/392/152/402"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/265"), (some "437/156/34/392/152/404"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/287/352"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/287/369"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/287/1"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/322"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/369"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/1"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/308/436/18/308"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/18/322"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "393/156/308/436/64/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/64/152"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/105"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/122/152/389"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/179"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/217/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/217/52"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/217/78"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/232"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/308/436/250"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/254"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/258"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/266"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/0/428/0/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/0/428/0/287"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/335"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/369/152/394"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/78"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/435/152/428/105"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/335"), (some "437/156/34/392/152/389"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/308/436/137"), (some "437/156/34/392/152/394"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/308/436/153"), (some "437/156/34/392/152/396"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/152"), (some "437/158/237/392/257/257/389"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/389", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/436/152", "393/156/352/436/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/257"), (some "437/158/237/392/257/257/389"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/389", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/436/152", "393/156/352/436/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/308"), (some "437/158/237/392/257/287"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"437/158/237/392/257/287", ⟨2017, 8, 7, by decide +kernel⟩, ⟨["393/156/352/436/308", "393/156/352/436/322"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "393/156/352/436/322"), (some "437/158/237/392/257/287"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/287", ⟨2017, 8, 7, by decide +kernel⟩, ⟨["393/156/352/436/308", "393/156/352/436/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 8, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/335"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/352"), (some "437/158/237/392/257/0/394"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/369"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/1"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/18"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/32"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/436/52"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/64"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/78"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/90"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/105"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/122"), (some "437/158/237/392/257/0/389"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/0/389", ⟨2016, 10, 7, by decide +kernel⟩, ⟨["393/156/352/436/335", "393/156/352/436/369", "393/156/352/436/1", "393/156/352/436/18", "393/156/352/436/32", "393/156/352/436/52", "393/156/352/436/64", "393/156/352/436/78", "393/156/352/436/90", "393/156/352/436/105", "393/156/352/436/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 7, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/374"), (some "437/158/237/392/257/152/389"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/152/389", ⟨2016, 11, 28, by decide +kernel⟩, ⟨["393/156/352/436/374"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/0"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/152"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/257"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/287"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/308"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/435/0/428/322"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/335"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/352"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/369"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/1"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/18"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/32"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/52"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/64"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/78"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/90"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/105"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/435/0/428/122"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/137"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/0/428/153"), (some "437/158/237/392/257/257/394"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/394", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/257/257"), (some "437/158/237/392/257/152/394"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/152/394", ⟨2016, 11, 28, by decide +kernel⟩, ⟨["393/156/352/435/308/428/257/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/287/152"), (some "437/158/237/392/257/257/396"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/396", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/308/428/287/152", "393/156/352/435/308/428/287/257", "393/156/352/435/308/428/308/257", "393/156/352/435/308/428/369", "393/156/352/435/308/428/18/152", "393/156/352/435/308/428/18/257", "393/156/352/435/308/428/18/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/287/257"), (some "437/158/237/392/257/257/396"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/396", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/308/428/287/152", "393/156/352/435/308/428/287/257", "393/156/352/435/308/428/308/257", "393/156/352/435/308/428/369", "393/156/352/435/308/428/18/152", "393/156/352/435/308/428/18/257", "393/156/352/435/308/428/18/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/308/257"), (some "437/158/237/392/257/257/396"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/396", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/308/428/287/152", "393/156/352/435/308/428/287/257", "393/156/352/435/308/428/308/257", "393/156/352/435/308/428/369", "393/156/352/435/308/428/18/152", "393/156/352/435/308/428/18/257", "393/156/352/435/308/428/18/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/369"), (some "437/158/237/392/257/257/396"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/396", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/308/428/287/152", "393/156/352/435/308/428/287/257", "393/156/352/435/308/428/308/257", "393/156/352/435/308/428/369", "393/156/352/435/308/428/18/152", "393/156/352/435/308/428/18/257", "393/156/352/435/308/428/18/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/18/152"), (some "437/158/237/392/257/257/396"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/396", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/308/428/287/152", "393/156/352/435/308/428/287/257", "393/156/352/435/308/428/308/257", "393/156/352/435/308/428/369", "393/156/352/435/308/428/18/152", "393/156/352/435/308/428/18/257", "393/156/352/435/308/428/18/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/18/257"), (some "437/158/237/392/257/257/396"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/396", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/308/428/287/152", "393/156/352/435/308/428/287/257", "393/156/352/435/308/428/308/257", "393/156/352/435/308/428/369", "393/156/352/435/308/428/18/152", "393/156/352/435/308/428/18/257", "393/156/352/435/308/428/18/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/435/308/428/18/287"), (some "437/158/237/392/257/257/396"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/158/237/392/257/257/396", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["393/156/352/435/308/428/287/152", "393/156/352/435/308/428/287/257", "393/156/352/435/308/428/308/257", "393/156/352/435/308/428/369", "393/156/352/435/308/428/18/152", "393/156/352/435/308/428/18/257", "393/156/352/435/308/428/18/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/137"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
