import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/90/428/232"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/240"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/245"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/250"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/254"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/258"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/261"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/265"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/271"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/272"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/275"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/279"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/90/428/283"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/285"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/288"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/291"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/294"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/296"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/297"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/298"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/300"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/304"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/305"), (some "443/159/255/392/257/152"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/90/428/153"), (some "443/159/20/433/308/394"), (some ⟨2017, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"443/159/20/433/308/394", ⟨2017, 2, 8, by decide +kernel⟩, ⟨["442/156/137/435/90/428/153"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/90/428/266"), (some "443/159/20/433/308/396"), (some ⟨2017, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"443/159/20/433/308/396", ⟨2017, 2, 8, by decide +kernel⟩, ⟨["442/156/137/435/90/428/266"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "442/156/137/435/105/428/78/0"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/0"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/152"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/257"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/287"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/308"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/322"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/335"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/352"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/369"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/1"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/122/428/18"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/122/428/32"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/0"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/152"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/257"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/287"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/308"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/322"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/335"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/352"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/369"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/137/428/1"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/153/428/322/257"), (some "443/159/255/392/152/389"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/192"), (some "443/159/255/392/152/389"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/0"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/152"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/257"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/287"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/308"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/322/0"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/322/152"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/322/287"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/335"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/352"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/153/428/369"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/1"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/18"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/32"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/52"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/64"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/78"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/90"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/105"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/122"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/137"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/137/435/153/428/153"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/137/435/153/428/179"), (some "443/159/255/392/152/394"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/153/436/64"), (some "443/156/263/392/257/389"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/389", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/64", "442/156/153/436/78", "442/156/153/436/90", "442/156/153/436/105", "442/156/153/436/122"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/78"), (some "443/156/263/392/257/389"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/389", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/64", "442/156/153/436/78", "442/156/153/436/90", "442/156/153/436/105", "442/156/153/436/122"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/90"), (some "443/156/263/392/257/389"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/389", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/64", "442/156/153/436/78", "442/156/153/436/90", "442/156/153/436/105", "442/156/153/436/122"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/105"), (some "443/156/263/392/257/389"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/389", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/64", "442/156/153/436/78", "442/156/153/436/90", "442/156/153/436/105", "442/156/153/436/122"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/122"), (some "443/156/263/392/257/389"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/389", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/64", "442/156/153/436/78", "442/156/153/436/90", "442/156/153/436/105", "442/156/153/436/122"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/137/152"), (some "443/156/263/392/257/394"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/394", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/137/152", "442/156/153/436/137/257", "442/156/153/436/137/308", "442/156/153/436/137/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/137/257"), (some "443/156/263/392/257/394"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/394", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/137/152", "442/156/153/436/137/257", "442/156/153/436/137/308", "442/156/153/436/137/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/137/308"), (some "443/156/263/392/257/394"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/394", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/137/152", "442/156/153/436/137/257", "442/156/153/436/137/308", "442/156/153/436/137/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/137/322"), (some "443/156/263/392/257/394"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/394", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/137/152", "442/156/153/436/137/257", "442/156/153/436/137/308", "442/156/153/436/137/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/153"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/179"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/153/436/192"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/204"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/217"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/232"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/240"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "442/156/153/436/245"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/250"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/254"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/258"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/261"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/265"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "442/156/153/436/266"), (some "443/156/263/392/257/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"443/156/263/392/257/396", ⟨2014, 12, 5, by decide +kernel⟩, ⟨["442/156/153/436/153", "442/156/153/436/179", "442/156/153/436/192", "442/156/153/436/204", "442/156/153/436/217", "442/156/153/436/232", "442/156/153/436/240", "442/156/153/436/245", "442/156/153/436/250", "442/156/153/436/254", "442/156/153/436/258", "442/156/153/436/261", "442/156/153/436/265", "442/156/153/436/266", "442/156/153/436/271", "442/156/153/436/272", "442/156/153/436/275"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
