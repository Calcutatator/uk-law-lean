import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/436/153"), (some "449/157/254/392/257/413"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/153"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/179"), (some "449/157/254/392/152/417"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/179"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/192"), (some "449/157/254/392/257/415"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/192"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/204"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/217"), (some "449/157/254/392/152/419"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/217"), (some "449/157/254/392/257/417"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/217"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/232"), (some "449/157/254/392/152/421"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/232"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/436/240"), (some "449/157/254/392/152/425"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/240"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/245"), (some "449/157/254/392/152/427"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/245"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/250"), (some "449/157/254/392/152/431"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/250"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/254"), (some "449/157/254/392/152/432"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/254"), (some "449/157/254/392/257/419"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/254"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/258"), (some "449/157/254/392/152/434"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/258"), (some "449/157/254/392/257/421"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/258"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/436/261"), (some "449/157/254/392/152/438"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/261"), (some "449/157/254/392/257/425"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/261"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/265"), (some "449/157/254/392/257/427"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/265"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/266"), (some "449/157/254/392/152/439"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/266"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/271"), (some "449/157/254/392/257/431"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/271"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/272"), (some "449/157/254/392/152/444"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/272"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/275"), (some "449/157/254/392/152/448"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/436/275"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/279"), (some "449/157/254/392/152/450"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/279"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/283"), (some "449/157/254/392/257/432"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/283"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/285"), (some "449/157/254/392/257/434"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/285"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/288"), (some "449/157/254/392/257/434"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/288"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/291"), (some "449/157/254/392/152/464"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/291"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/294"), (some "449/156/92/392/152/389"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/436/294"), (some "391/156/308/436/309/152"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/296"), (some "449/156/92/392/257"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/296"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/297"), (some "449/156/92/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/297"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/298"), (some "391/156/308/436/309/0/394"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/308/436/309/0/394", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["391/156/308/436/298"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "391/156/308/436/300"), (some "391/156/308/436/309/0/396"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/308/436/309/0/396", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["391/156/308/436/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "391/156/308/436/304"), (some "391/156/308/436/309/0/398"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/308/436/309/0/398", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["391/156/308/436/304"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "391/156/308/436/305"), (some "449/157/254/392/257/438"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/305"), (some "449/156/92/392/152/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/436/305"), (some "391/156/308/436/309"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/308/436/306"), (some "391/156/308/436/309/0/400"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/308/436/309/0/400", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["391/156/308/436/306"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/436/309"), (some "391/156/308/436/309/0/402"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/308/436/309/0/402", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["391/156/308/436/309"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "391/156/308/436/310"), (some "391/156/308/436/309/0/404"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"391/156/308/436/309/0/404", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["391/156/308/436/310"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "391/156/308/435/0/428/0"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/152"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/257/287/394"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/352"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/0"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/152"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/257"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/287"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/308"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/435/0/428/369/322"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/335"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/352"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/1"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/18"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/52"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/64"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/78"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/90"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/105"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/122"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/137"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/308/435/0/428/153"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/179"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/192"), (some "449/157/254/392/257/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "449/156/188/392/152/394/408"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "391/156/308/435/0/428/287"), (some "449/156/188/392/152/394/409"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/308"), (some "449/156/188/392/152/394/410"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/322"), (some "449/156/188/392/152/394/411"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/335"), (some "449/156/188/392/152/394/444"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/0"), (some "449/156/188/392/152/394/445"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/152"), (some "449/156/188/392/152/394/445"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/369/257"), (some "449/156/188/392/152/394/445"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/308/435/0/428/32"), (some "449/156/188/392/152/394/446"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
