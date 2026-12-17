import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/2"), (some "443/156/366/392/335/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/11"), (some "443/157/282/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/282/392/152/398", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/322/436/11"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/322/436/12"), (some "443/156/366/392/335/398"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/28"), (some "443/156/97/392/257/0/389"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/29"), (some "443/156/97/392/257/0/394"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/31"), (some "443/156/97/392/257/0/396"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/33"), (some "443/156/97/392/257/0/398"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/34"), (some "443/156/97/392/257/0/400"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/36"), (some "443/156/97/392/257/0/402"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/38/0"), (some "443/156/97/392/257/0/404"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/38/152"), (some "443/156/97/392/257/0/404"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/40"), (some "443/156/97/392/322/389"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/43"), (some "443/156/97/392/322/394"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/44/0"), (some "443/156/97/392/257/0/406"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/44/0"), (some "443/156/97/392/308/0"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/44/0"), (some "443/156/97/392/322/396"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/44/0"), (some "443/156/97/392/352"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/44/152"), (some "443/156/97/392/322/396"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/44/257"), (some "443/156/97/392/322/396"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/44/287"), (some "443/156/97/392/322/396"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/287/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/436/46/152/389"), (some "443/156/97/392/257/0/408"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/46/152/394"), (some "443/156/97/392/257/0/408"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/322/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/48/152/389"), (some "443/156/97/392/257/0/413"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/48/152/394"), (some "443/156/97/392/257/0/413"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/48/152/396"), (some "443/156/97/392/257/0/413"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/51/0"), (some "443/156/97/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/51/0"), (some "443/156/97/392/322/400"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/51/152"), (some "443/156/97/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/51/257"), (some "443/156/97/392/287/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/53"), (some "443/156/97/392/287/396"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/54"), (some "443/156/97/392/257/0/415"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/55"), (some "443/156/97/392/257/0/417"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/56"), (some "443/156/97/392/257/0/419"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/57"), (some "443/156/97/392/257/0/421"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/0/428/0"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/152"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/257"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/287"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/308"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/322"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/335"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/352"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/369"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/1"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/0/428/18"), (some "443/156/366/392/308/402"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/0"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/152/428/152"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/257"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/287"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/308"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/322"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/335"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/352"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/369"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/1"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/18"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/32"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/52"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/152/428/64"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/78"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/90"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/105"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/122"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/137"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/153"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/179"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/192"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/204"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/217"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/232"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/152/428/240"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/245"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/250"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/254"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/258"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/261"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/265"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/266"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/271"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/272"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/275"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/279"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/152/428/283"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/285"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/288"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/291"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/294"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/296"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/297"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/298"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/300"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/304"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/305"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/152/428/306"), (some "443/156/366/392/287/402"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
