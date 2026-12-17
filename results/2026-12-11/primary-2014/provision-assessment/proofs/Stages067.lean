import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/436/1/257"), (some "449/159/50/392/257/396"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/152"), (some "449/159/50/392/257/396"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/287"), (some "449/159/50/392/257/396"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/0"), (some "449/159/50/392/257/398"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/257"), (some "449/159/50/392/257/398"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/152"), (some "449/159/50/392/257/398"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/287"), (some "449/159/50/392/257/398"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/308"), (some "449/159/50/392/257/398"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/372"), (some "443/159/301/392/287/398/409"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/378"), (some "443/159/301/392/287/398/410"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/352"), (some "449/159/50/392/257/389"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/369"), (some "449/159/50/392/257/394"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/436/105"), (some "449/159/50/392/152/389"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/283"), (some "449/159/50/392/152/394"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/352"), (some "443/160/286/392/152/389"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/369"), (some "443/160/286/392/152/394"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/122"), (some "443/159/301/392/308/389"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/137"), (some "443/159/301/392/308/394"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/153"), (some "443/159/301/392/308/396"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/317"), (some "443/159/301/392/308/398"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/159/301/392/308/400/408"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/314"), (some "443/159/301/392/308/400/409"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/315"), (some "443/159/301/392/308/400/409"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/317"), (some "443/159/301/392/308/400/409"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/318"), (some "443/159/301/392/308/400/409"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/363"), (some "443/159/301/392/308/400/410"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/365"), (some "443/159/301/392/308/400/410"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/367/389"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/367/394"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/352/0"), (some "443/158/4/392/152/394"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/352/0"), (some "443/157/347/392/152/0/389/408"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/352/152"), (some "443/157/347/392/152/0/389/409"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/369/0"), (some "443/158/4/392/152/396/408"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/369/152"), (some "443/158/4/392/152/396/409"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/369/257"), (some "443/158/4/392/152/396/409"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/0"), (some "443/159/301/392/257/398/408"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/436/1/0"), (some "443/159/301/392/287/389"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/257"), (some "443/159/301/392/287/389"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/0"), (some "443/157/143/392/152/394/408"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/152"), (some "443/159/301/392/287/389"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/287"), (some "443/159/301/392/287/389"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/257"), (some "443/159/301/392/257/398/409"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/1/257"), (some "443/157/143/392/152/394/409"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/0"), (some "443/159/301/392/257/400/408"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/0"), (some "443/159/301/392/287/394"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/257"), (some "443/159/301/392/287/394"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/0"), (some "443/157/143/392/152/396/408"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/152"), (some "443/159/301/392/287/394"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/436/18/287"), (some "443/159/301/392/287/394"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/257"), (some "443/159/301/392/257/400/409"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/18/257"), (some "443/157/143/392/152/396/409"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/64/0"), (some "443/157/143/392/152/398"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/64/257"), (some "443/157/143/392/152/398"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/64/152"), (some "443/157/143/392/152/398"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/64/152"), (some "443/157/347/392/152/152/389"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/90/0"), (some "443/157/72/392/287/389"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/90/152"), (some "443/157/72/392/152/389"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/90/152"), (some "443/157/72/392/287/389"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/105"), (some "443/158/303/392/152/398"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/105"), (some "443/157/72/392/152/394"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/436/105"), (some "443/157/347/392/152/0/394"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/192"), (some "443/157/143/392/152/400"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/204"), (some "443/158/303/392/152/400"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/204"), (some "443/157/347/392/152/257/389"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/204"), (some "443/156/269/392/152/0/389"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/217"), (some "443/157/347/392/152/0/396"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/232/0"), (some "443/158/303/392/152/402"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/232/152"), (some "443/158/303/392/152/402"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/232/287"), (some "443/158/303/392/152/402"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/254/0"), (some "443/158/4/392/152/398"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/398", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/254"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/254/257"), (some "443/158/4/392/152/398"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/398", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/254"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/254/287"), (some "443/158/4/392/152/398"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/398", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/254"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/436/254/322"), (some "443/158/4/392/152/398"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/398", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/254"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/254/152"), (some "443/158/4/392/152/398"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"443/158/4/392/152/398", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/254"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/254/308"), (some "443/158/4/392/152/398"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"443/158/4/392/152/398", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/254"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/254/152"), (some "443/156/269/392/152/152/389"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/254/308"), (some "443/156/269/392/152/152/389"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/254/335"), (some "443/157/72/392/152/396"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/258/0"), (some "443/158/4/392/152/400"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/400", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/258/257"), (some "443/158/4/392/152/400"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/400", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/258/287"), (some "443/158/4/392/152/400"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/400", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/258/322"), (some "443/158/4/392/152/400"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/158/4/392/152/400", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/258/152"), (some "443/158/4/392/152/400"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"443/158/4/392/152/400", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/258/308"), (some "443/158/4/392/152/400"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"443/158/4/392/152/400", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["442/156/179/436/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/436/258/152"), (some "443/156/269/392/152/152/394"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/258/308"), (some "443/156/269/392/152/152/394"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/258/335"), (some "443/157/72/392/152/398"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/261"), (some "443/159/301/392/257/402"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/265"), (some "443/159/301/392/257/404"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/265"), (some "443/159/320/392/152/389"), (some ⟨2017, 3, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/159/320/392/152/389", ⟨2017, 3, 6, by decide +kernel⟩, ⟨["442/156/179/436/265"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/436/271/0"), (some "443/158/303/392/257/396/409"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/271/257"), (some "443/158/303/392/257/396/408"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/279"), (some "443/158/303/392/152/404"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/283"), (some "443/158/303/392/152/406"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/283"), (some "443/157/347/392/152/257/394"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/436/283"), (some "443/156/269/392/152/0/394"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
