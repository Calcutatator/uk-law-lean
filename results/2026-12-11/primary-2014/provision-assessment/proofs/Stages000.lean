import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/0/436/0"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/152"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/257"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/287"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/308"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/322"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/335"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/352"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/369"), (some "391/156/0/436/18/0"), (some ⟨2014, 1, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/0/436/18/0", ⟨2014, 1, 27, by decide +kernel⟩, ⟨["391/156/0/436/369", "391/156/0/436/18", "391/156/0/436/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/1"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/18"), (some "391/156/0/436/18/0"), (some ⟨2014, 1, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/0/436/18/0", ⟨2014, 1, 27, by decide +kernel⟩, ⟨["391/156/0/436/369", "391/156/0/436/18", "391/156/0/436/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/32"), (some "391/156/0/436/18/0"), (some ⟨2014, 1, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/0/436/18/0", ⟨2014, 1, 27, by decide +kernel⟩, ⟨["391/156/0/436/369", "391/156/0/436/18", "391/156/0/436/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 27, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/0/435/0"), (some "391/156/0/436/18"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/0"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/152"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/257"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/287"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/308"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/322"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/335"), (some "391/156/0/436/18/152"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/0/436/0"), (some "449/156/107/392/257/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/389", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/152"), (some "449/156/107/392/257/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/394", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/257"), (some "449/156/107/392/152"), (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/0/436/257"), (some "449/156/107/392/257/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [⟨"449/156/107/392/257/396", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/257"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/0/436/287"), (some "449/156/107/392/257/398"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/398", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/308"), (some "449/156/107/392/257/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/400", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/322"), (some "449/156/107/392/257/402"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/402", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/335"), (some "449/156/107/392/257/404"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/404", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/335"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/352"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/436/1"), (some "449/156/107/392/257/408"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"449/156/107/392/257/408", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/0/435/0"), (some "449/156/107/392/257/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/394", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/0"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/152"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/257"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/287"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/308"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/0/435/152/428/322"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/0/435/152/428/335"), (some "449/156/107/392/257/406"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"449/156/107/392/257/406", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["391/156/0/436/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/152/436/0"), (some "391/156/152/436/257/152"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/152/436/257/152", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["391/156/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/152/436/152"), (some "391/156/152/436/257/152"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/152/436/257/152", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["391/156/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/152/436/257"), (some "391/156/152/436/257/152"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/152/436/257/152", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["391/156/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/0"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/152"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/257"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/287"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/308"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/322"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/335"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/257/436/352"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/369"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/257/436/1"), (some "391/156/257/436/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/257/436/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["391/156/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "391/156/287/436/0"), (some "391/156/287/436/151/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/152"), (some "391/156/287/436/151/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/257"), (some "391/156/287/436/151/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/287"), (some "391/156/287/436/151/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/308"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/308"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/322"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/322"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/335"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/287/436/335"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/352"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/352"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/369"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/369"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/1"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/1"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/18"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/18"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/32"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/32"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/52"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/287/436/52"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/64"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/64"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/78"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/78"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/90"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/90"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/105"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/105"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/122"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/122"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/137"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/287/436/137"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/153"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/153"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/179"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/179"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/192"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/192"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/204"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/204"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/217"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/287/436/217"), (some "391/156/287/436/151/152"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/287/436/232"), (some "449/158/293/392/152"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
