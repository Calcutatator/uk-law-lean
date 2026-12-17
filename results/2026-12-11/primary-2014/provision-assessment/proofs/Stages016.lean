import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/436/153"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/179"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/192"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/204"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/217"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/232"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/240"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/245"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/250"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/254"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/258"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/261"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/436/265"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/266"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/271"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/272"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/275"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/279"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/283"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/285"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/288"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/291"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/294"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/296"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/436/297"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/298"), (some "437/158/323/392/152/389/408"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/0"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/152"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/257"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/287"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/308"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/322"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/335"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/352"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/369"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/1"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/435/152/428/18"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/32"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/152/428/52"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/0"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/152"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/257"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/287"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/308"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/322"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/335"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/352"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/369"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/435/257/428/1"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/18"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/32"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/52"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/257/428/64"), (some "437/158/323/392/152/389/410"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/333"), (some "437/158/323/392/152/389/409"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/381"), (some "437/158/323/392/152/394"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/137"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/258"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/261"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/266"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/271"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/436/272"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/279"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/285"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/296"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/297"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/337"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/340"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/342"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/372"), (some "437/157/290/392/257/0"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/383"), none, (some ⟨2016, 1, 5, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/385"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/18/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/435/308/428/18/308"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/18/322"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/352"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/342"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/385"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/287/0"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/287/287"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/308/0"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/308/152"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/18/0"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/18/308"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/435/308/428/18/322"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/352/435/308/428/32/1"), none, (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/157/10/392/152"), (some ⟨2015, 3, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "393/156/352/436/0"), (some "437/157/324/392/152/257"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/157/324/392/152/257", ⟨2015, 6, 15, by decide +kernel⟩, ⟨["393/156/352/436/0", "393/156/352/436/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 15, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/287"), (some "437/157/324/392/152/257"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"437/157/324/392/152/257", ⟨2015, 6, 15, by decide +kernel⟩, ⟨["393/156/352/436/0", "393/156/352/436/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 15, by decide +kernel⟩], 1),
  (⟨(some "393/156/352/436/317"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/318"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/320"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/321"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/323"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/324"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/325"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/352/436/326"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
