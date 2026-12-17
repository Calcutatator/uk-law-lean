import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/435/0/428/0"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/152"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/257"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/287"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/308"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/322"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/335"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/352"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/369"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/1"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/18"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/32"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/435/0/428/52"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/64"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/78"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/90"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/105"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/122"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/137"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/153"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/179"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/192"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/152/428/0"), (some "449/157/103/392/152/396"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/152/428/0"), (some "449/157/254/392/152/465"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/435/152/428/257"), (some "449/157/254/392/152/465"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/152/428/152"), (some "449/157/254/392/257/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/152/428/0"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/152/428/152"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/152/428/257"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/257/428/0/0"), (some "449/157/254/392/257/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/0/152"), (some "449/157/254/392/257/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/0/322"), (some "449/157/254/392/257/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/0/287"), (some "449/157/254/392/257/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/0/308"), (some "449/157/254/392/257/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/152"), (some "449/157/254/392/257/448"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/257"), (some "449/157/254/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/435/257/428/0/0"), (some "449/156/92/392/152/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/0/152"), (some "449/156/92/392/152/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/0/322"), (some "449/156/92/392/152/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/257/428/0"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/257/428/257"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/435/257/428/152"), (some "391/156/308/436/309/257"), (some ⟨2014, 7, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/287"), (some "449/157/254/392/152/390"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/287"), (some "391/156/308/436/309/0/389"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/308/436/309/0/389", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["391/156/308/436/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/322/436/0"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/152"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/257"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/287"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/322/436/308"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/322"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/335"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/352"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/369"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/1"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/18"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/32"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/52"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/64"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/78"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/90"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/322/436/105"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/122"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/137"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/322/436/153"), (some "391/156/322/436/137"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/287"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/308"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/322"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/335"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/352"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/369"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/1"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/18"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/32"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/52"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/250"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/254"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/258"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/261"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/265"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/266"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/271"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/272"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/288"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/291"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/294"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/296"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/297"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/300"), (some "449/158/13/392/152"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/0"), (some "449/157/129/392/152/389"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/0"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/152"), (some "449/157/129/392/152/394"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/152"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/152"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/257"), (some "449/157/129/392/152/396"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/257"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/257"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
