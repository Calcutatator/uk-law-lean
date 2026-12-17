import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/435/322/428/287"), (some "443/156/264/392/152/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/322/428/152/352"), (some "443/156/229/392/287/0/404"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/0"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/152"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/257"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/287"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/308"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/322"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/335"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/352"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/369"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/1"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/435/335/428/18"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/32"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/52"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/64"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/78"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/90"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/105"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/122"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/137"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/153"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/179"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/192"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/435/335/428/204"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/217"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/232"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/240"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/245"), (some "443/156/229/392/308/419"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/335/428/369"), (some "443/156/109/392/257/257/394"), (some ⟨2014, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/435/352/428/0"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/152"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/257"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/287"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/308"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/322"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/435/352/428/335"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/352"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/369"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/1"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/18"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/435/352/428/32"), (some "443/156/229/392/308/421"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/229/392/308/421", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["442/156/204/435/352"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/204/436/0"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/204/436/152/257"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/152/287"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/152/257"), (some "443/156/229/392/152/0/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/152/287"), (some "443/156/229/392/152/0/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/257"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/287"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/308"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/322"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/335"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/352"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/369"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/1"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/18"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/0"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/152"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/0"), (some "443/156/229/392/152/0/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/32/152"), (some "443/156/229/392/152/0/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/257"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/287"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/308"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/322"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/335"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/352"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/369"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/1"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/32/18"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/0"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/152"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/52/257"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/287"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/308"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/322"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/335"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/352"), (some "443/157/388/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/335"), (some "443/156/229/392/152/0/396"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/52/352"), (some "443/156/229/392/152/0/396"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/0"), (some "443/157/388/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/257"), (some "443/157/388/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/287"), (some "443/157/388/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/308"), (some "443/157/388/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/64/322"), (some "443/157/388/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/335"), (some "443/157/388/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/352"), (some "443/157/388/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/308"), (some "443/156/229/392/152/0/398"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/322"), (some "443/156/229/392/152/0/398"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/335"), (some "443/156/229/392/152/0/398"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/64/352"), (some "443/156/229/392/152/0/398"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/388/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨none, (some "443/156/229/392/152/0/400"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/204/436/105/352"), (some "443/157/388/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/105/352"), (some "443/156/229/392/335/0"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/388/392/257"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
