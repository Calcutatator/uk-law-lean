import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/436/122/287"), (some "443/158/167/392/152/396"), (some ⟨2016, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/137"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/137/0"), none, (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/137/257"), none, (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/153"), (some "443/158/167/392/152/398"), (some ⟨2016, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/153"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/179"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/192"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/192/0"), none, (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/204"), (some "443/157/172/392/152/389"), (some ⟨2016, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/204"), (some "443/157/74/392/152/152/389"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/204"), none, (some ⟨2014, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/436/204"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/0"), (some "443/157/74/392/152/0/389"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/152"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/257"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/287"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/308"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/322"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/335"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/352"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/217/369"), (some "443/157/57/392/152/152"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/232"), (some "443/157/101/392/152/389"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/436/232"), (some "443/157/74/392/257/389"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/232"), none, (some ⟨2014, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/250/0"), (some "443/157/74/392/287"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"443/157/74/392/287", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["442/156/137/436/250/0", "442/156/137/436/250/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "442/156/137/436/250/152"), (some "443/157/74/392/287"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"443/157/74/392/287", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["442/156/137/436/250/0", "442/156/137/436/250/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "442/156/137/436/250/257"), (some "443/157/74/392/152/152/394"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"443/157/74/392/152/152/394", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["442/156/137/436/250/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "442/156/137/436/258"), (some "443/159/255/392/257/0/389"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/258"), (some "443/159/255/392/257/0/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/0"), (some "443/159/255/392/257/0/389"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/152"), (some "443/159/255/392/257/0/389"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/257"), (some "443/159/255/392/257/0/389"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/287"), (some "443/159/255/392/257/0/389"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/0"), (some "443/159/255/392/257/0/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/436/261/152"), (some "443/159/255/392/257/0/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/257"), (some "443/159/255/392/257/0/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/287"), (some "443/159/255/392/257/0/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/308"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/261/308"), (some "443/159/20/433/308/389"), (some ⟨2017, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"443/159/20/433/308/389", ⟨2017, 2, 8, by decide +kernel⟩, ⟨["442/156/137/436/261/308"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/137/436/265"), (some "443/159/255/392/257/0/389"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/265"), (some "443/159/255/392/257/0/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/266"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/275"), (some "443/157/57/392/152/257"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"443/157/57/392/152/257", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["442/156/137/436/275"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/137/436/279"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/283"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/285"), (some "443/156/214/392/152/0/394"), (some ⟨2014, 9, 12, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/436/288"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/294"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/296"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/297"), (some "443/159/373/433/152/0"), (some ⟨2017, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/298"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/300"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/306"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/309"), (some "443/159/255/392/152/389"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/309"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/436/311"), (some "443/156/148/392/152"), (some ⟨2014, 7, 23, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/0/428/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/0/428/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/0/428/257"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/0/428/287"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/0/428/308"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/0/428/322"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/0/428/335"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/152/428/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/152/428/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/152/428/257"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/152/428/287"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/257"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/257/428/287"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/308"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/322"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/335"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/352"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/257/428/369"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/287/428/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/287/428/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/287/428/257"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/287/428/287"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/287/428/308"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/308/428/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/308/428/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/308/428/257"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/308/428/287"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/308/428/308"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/322/428/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/322/428/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/322/428/257"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/322/428/287"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/322/428/308"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/322/428/322"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/335/428/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/335/428/152"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
