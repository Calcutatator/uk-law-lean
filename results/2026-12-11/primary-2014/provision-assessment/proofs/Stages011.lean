import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/51"), (some "449/158/5/392/152/287"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/51"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/53"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/53"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/54"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "449/161/316/392/152"), (some ⟨2019, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "449/158/5/392/152/308"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "391/156/335/436/54/287/396"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/55"), (some "391/156/335/436/70/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/56"), (some "391/156/335/436/70/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/57"), (some "391/156/335/436/70/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/58"), (some "391/156/335/436/70/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/59"), (some "391/156/335/436/70/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/61"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/61"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/62"), (some "449/158/5/392/152/322"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/62"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/63"), (some "449/157/170/392/152"), (some ⟨2015, 12, 16, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/63"), (some "449/157/170/392/152"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/63"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/65"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/65"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/66"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/66"), (some "391/156/335/436/70/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/67"), (some "391/156/335/436/70/0/389"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/335/436/70/0/389", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["391/156/335/436/67"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/68"), (some "391/156/335/436/70/0/394"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/335/436/70/0/394", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["391/156/335/436/68"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/69"), (some "391/156/335/436/70/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/70"), (some "391/156/335/436/70/0/396"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/335/436/70/0/396", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["391/156/335/436/70"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/71"), (some "391/156/335/436/70/0/398"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/335/436/70/0/398", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["391/156/335/436/71"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/435/0/428/0"), (some "449/157/129/392/152/398"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/0/428/152"), (some "449/157/129/392/152/398"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/0/428/257"), (some "449/157/129/392/152/398"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/0/428/287"), (some "449/157/129/392/152/398"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/0/428/308"), (some "449/157/129/392/152/398"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/0/428/0"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/0/428/152"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/435/0/428/257"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/0/428/287"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/0/428/308"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/152/428/0"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/152/428/152"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/152/428/257"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/152/428/0"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/152/428/0"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/152/428/152"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/152/428/257"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/254"), (some "449/157/170/392/152"), (some ⟨2015, 12, 16, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/254"), (some "449/157/170/392/152"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/435/257/428/0"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/152"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/257"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/287"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/308"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/322"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/335"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/352"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/369"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/1"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/18"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/32"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/435/257/428/52"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/64"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/78"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/90"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/105"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/122"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/137"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/153"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/179"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/192"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/204"), (some "449/157/284/392/152/406"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/217"), (some "449/157/284/392/152/406"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/435/257/428/232"), (some "449/157/284/392/152/406"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/240"), (some "449/157/284/392/152/406"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/245"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/250"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/258"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/435/257/428/0"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/152"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/257"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/287"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/308"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/322"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/335"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/435/257/428/352"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/369"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/1"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/18"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/32"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/52"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/64"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/78"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/90"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/105"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/122"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/435/257/428/137"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
