import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "441/156/0/435/152/428/64"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/78"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/90"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/105"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/122"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "441/156/0/435/152/428/153"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/0"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/152/436/0/0"), (some "440/156/287/392/152"), (some ⟨2014, 11, 14, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/152/436/0/152"), (some "440/156/308/392/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/152/436/0/257"), (some "440/156/308/392/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/152/436/152"), (some "440/156/308/392/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "441/156/152/436/257"), (some "440/156/308/392/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/152/436/287"), (some "440/156/287/392/152"), (some ⟨2014, 11, 14, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/152/435"), (some "440/156/308/392/152"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/0/436/0"), (some "443/156/299/392/257/389"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/389", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/0", "442/156/0/436/152", "442/156/0/436/257", "442/156/0/436/287", "442/156/0/436/308", "442/156/0/436/322"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/152"), (some "443/156/299/392/257/389"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/389", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/0", "442/156/0/436/152", "442/156/0/436/257", "442/156/0/436/287", "442/156/0/436/308", "442/156/0/436/322"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/257"), (some "443/156/299/392/257/389"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/389", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/0", "442/156/0/436/152", "442/156/0/436/257", "442/156/0/436/287", "442/156/0/436/308", "442/156/0/436/322"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/287"), (some "443/156/299/392/257/389"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/389", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/0", "442/156/0/436/152", "442/156/0/436/257", "442/156/0/436/287", "442/156/0/436/308", "442/156/0/436/322"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/308"), (some "443/156/299/392/257/389"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/389", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/0", "442/156/0/436/152", "442/156/0/436/257", "442/156/0/436/287", "442/156/0/436/308", "442/156/0/436/322"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/322"), (some "443/156/299/392/257/389"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/389", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/0", "442/156/0/436/152", "442/156/0/436/257", "442/156/0/436/287", "442/156/0/436/308", "442/156/0/436/322"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/335"), (some "443/156/299/392/152"), (some ⟨2014, 3, 4, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/0/436/352"), (some "443/156/299/392/257/394"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/394", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/352", "442/156/0/436/369", "442/156/0/436/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/369"), (some "443/156/299/392/257/394"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/394", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/352", "442/156/0/436/369", "442/156/0/436/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/0/436/1"), (some "443/156/299/392/257/394"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/394", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/352", "442/156/0/436/369", "442/156/0/436/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/18"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/32"), (some "443/156/299/392/257/398"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/398", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/32", "442/156/0/435/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/52"), (some "443/156/299/392/287"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/287", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/0/436/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/64"), (some "443/156/299/392/257/400"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/400", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/64"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/105"), (some "443/156/299/392/257/402"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/402", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/105", "442/156/0/436/122"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/436/122"), (some "443/156/299/392/257/402"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/299/392/257/402", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/105", "442/156/0/436/122"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/0"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/152"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/257"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/287"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/308"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/0/435/0/428/322"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/335"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/352"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/369"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/1"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/18"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/32"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/52"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/64"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/78"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/90"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/105"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/0/435/0/428/122"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/137"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/153"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/0/428/179"), (some "443/156/299/392/257/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/396", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/18", "442/156/0/435/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/152/428/0"), (some "443/156/299/392/257/398"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/398", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/32", "442/156/0/435/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/152/428/152"), (some "443/156/299/392/257/398"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/398", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/32", "442/156/0/435/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/152/428/257"), (some "443/156/299/392/257/398"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/398", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/32", "442/156/0/435/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/152/428/287"), (some "443/156/299/392/257/398"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/398", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/32", "442/156/0/435/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/152/428/308"), (some "443/156/299/392/257/398"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/398", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/32", "442/156/0/435/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/0/435/152/428/322"), (some "443/156/299/392/257/398"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/299/392/257/398", ⟨2014, 3, 31, by decide +kernel⟩, ⟨["442/156/0/436/32", "442/156/0/435/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/152/436/0"), (some "443/157/360/392/257/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152"), (some "443/157/360/392/257/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/436/152/0"), (some "443/156/268/392/152/389"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/152"), (some "443/156/268/392/152/389"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/0"), (some "443/156/379/392/152/389"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/152"), (some "443/156/379/392/152/389"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/0"), (some "443/156/371/392/152/389"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/152"), (some "443/156/371/392/152/389"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/257"), (some "443/156/268/392/152/394"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/287"), (some "443/156/268/392/152/394"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/308"), (some "443/156/268/392/152/394"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/152/322"), (some "443/156/268/392/152/394"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/360/392/257/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/152/436/257/308"), (some "443/157/360/392/257/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/436/257/322"), (some "443/157/360/392/257/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/257/335"), (some "443/157/360/392/257/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/257/308"), (some "443/156/371/392/152/394"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/257/322"), (some "443/156/371/392/152/394"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/257/335"), (some "443/156/371/392/152/394"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/360/392/257/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/152/436/287/0/394"), (some "443/157/360/392/257/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/287/0/394"), (some "443/156/268/392/152/396"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/308"), (some "443/156/268/392/152/398"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/308"), (some "443/156/89/392/152/389"), (some ⟨2014, 6, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/308"), (some "443/156/371/392/152/394"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/322"), (some "443/157/360/392/257/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/436/322"), (some "443/156/89/392/152/389"), (some ⟨2014, 6, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/322"), (some "443/156/371/392/152/394"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/0"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/152"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/257"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/287"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/308"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/322"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/335"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/352"), (some "443/157/360/392/257/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/335/352"), (some "443/156/371/392/152/406"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/436/352"), (some "443/157/360/392/257/404"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
