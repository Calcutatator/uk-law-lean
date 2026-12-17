import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/18/435/152/428/0"), (some "423/157/142/392/152/400/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/152"), (some "423/157/142/392/152/400/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/257"), (some "423/157/142/392/152/400/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/287"), (some "423/157/142/392/152/400/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/308"), (some "423/157/142/392/152/400/408"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/152"), (some "423/157/142/392/152/400/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/257"), (some "423/157/142/392/152/400/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/287"), (some "423/157/142/392/152/400/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/308"), (some "423/157/142/392/152/400/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/322"), (some "423/157/142/392/152/400/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/335"), (some "423/157/142/392/152/400/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/352"), (some "423/157/142/392/152/400/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/18/435/152/428/322/265"), (some "423/157/142/392/152/400/410"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/266"), (some "423/157/142/392/152/400/410"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/271"), (some "423/157/142/392/152/400/410"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/279/389"), (some "423/157/142/392/152/400/411"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/279/394"), (some "423/157/142/392/152/400/411"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/335"), (some "423/157/142/392/152/400/412"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/352"), (some "423/157/142/392/152/400/412"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/369"), (some "423/157/142/392/152/400/412"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/1"), (some "423/157/142/392/152/400/412"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/18"), (some "423/157/142/392/152/400/412"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/285"), (some "423/157/142/392/152/400/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/288"), (some "423/157/142/392/152/400/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/18/435/152/428/322/291"), (some "423/157/142/392/152/400/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/294"), (some "423/157/142/392/152/400/445"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/297/398"), (some "423/157/142/392/152/400/446"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/152/428/322/298"), (some "423/157/142/392/152/400/447"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/18/435/257/429/0"), (some "423/157/142/392/152/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/436/257/0"), (some "423/157/272/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/436/308/0"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/436/308/152"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/0"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/152"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/257"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/287"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/32/435/257/428/308"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/322"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/335"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/352"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/369"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/1"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/18"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/32"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/52"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/64"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/78"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/90"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "422/156/32/435/257/428/105"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/122"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/137"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/153"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/179"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/192"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/204"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/217"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/232"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/240"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/257/428/245"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "422/156/32/435/287"), (some "423/157/272/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "441/156/0/436/152"), (some "443/156/176/392/152/152"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/257"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/287"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/308"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/322"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/335"), (some "443/156/176/392/152/152"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/352"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/369"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/1"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/18"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/32"), (some "443/156/176/392/152/152"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/52"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "441/156/0/436/64"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/78"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/90"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/105"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/122"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/137"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/436/153"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/0"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/137/287"), (some "443/156/176/392/152/0"), (some ⟨2014, 8, 6, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/137/308"), (some "443/156/176/392/152/0"), (some ⟨2014, 8, 6, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/335"), (some "443/156/176/392/152/152"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/369"), (some "443/156/176/392/152/152"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "441/156/0/435/152/428/137/32"), (some "443/156/176/392/152/152"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/0"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/152"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/257"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/287"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/308"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/322"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/352"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/1"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/18"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/32"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "441/156/0/435/152/428/52"), (some "443/156/60/392/152"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
