import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/305"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/306"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/309"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/310"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/311"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/312"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/314"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/315"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/317"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/318"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/320"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/321"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/323"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/324"), (some "443/159/319/433/257/400"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/325"), (some "443/159/319/433/152"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/325"), (some "443/159/319/433/287"), (some ⟨2017, 5, 16, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/326"), (some "443/159/319/433/257/402"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/328"), (some "443/159/319/433/257/402"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/330"), (some "443/159/319/433/257/404"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/331"), (some "443/159/319/433/257/404"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/152"), (some "443/159/319/433/152"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/257"), (some "443/159/319/433/152"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/287"), (some "443/159/319/433/152"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/152"), (some "443/159/319/433/287"), (some ⟨2017, 5, 16, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/340/257"), (some "443/159/319/433/287"), (some ⟨2017, 5, 16, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/287"), (some "443/159/319/433/287"), (some ⟨2017, 5, 16, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/0"), (some "443/159/319/433/152"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/0"), (some "443/159/319/433/287"), (some ⟨2017, 5, 16, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/152"), (some "443/159/319/433/257/389"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/257"), (some "443/159/319/433/152"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/257"), (some "443/159/319/433/287"), (some ⟨2017, 5, 16, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/287"), (some "443/159/319/433/152"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/287"), (some "443/159/319/433/287"), (some ⟨2017, 5, 16, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/308"), (some "443/159/319/433/257/394"), (some ⟨2017, 4, 21, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/0"), (some "443/158/16/433/152/389"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/152"), (some "443/158/16/433/152/389"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/257"), (some "443/158/16/433/257"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/287"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/308"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/322"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/335"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/352"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/369"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/1"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/18"), (some "443/158/16/433/152/394"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/52"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/64"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/78"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/90"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/105"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/122"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/137"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/153"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/179"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/192"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/204"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/217"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/232"), (some "443/158/16/433/152/396"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/258"), (some "443/158/16/433/152/398"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/265"), (some "443/158/16/433/152/400"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/266"), (some "443/158/16/433/152/400"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/271"), (some "443/158/16/433/152/400"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/272"), (some "443/158/16/433/152/400"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/275"), (some "443/158/16/433/152/400"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/279"), (some "443/158/16/433/152/400"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/283"), (some "443/158/16/433/152/400"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/288"), (some "443/158/16/433/152/402"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/291"), (some "443/158/16/433/152/402"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/294"), (some "443/158/16/433/152/402"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/297"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/298"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/300"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/304"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/305"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/306"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/309"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/310"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/311"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/312"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/314"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/315"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/317"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/318"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/320"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/321"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/323"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/324"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/325"), (some "443/158/16/433/152/404"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/330"), (some "443/158/16/433/152/406"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/331"), (some "443/158/16/433/152/406"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/152"), (some "443/158/16/433/152/408"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/257"), (some "443/158/16/433/152/408"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/287"), (some "443/158/16/433/152/408"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/240"), (some "443/158/344/433/152/0"), (some ⟨2016, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/158/344/433/152/0", ⟨2016, 7, 20, by decide +kernel⟩, ⟨["442/156/250/436/240", "442/156/250/436/245", "442/156/250/436/250", "442/156/250/436/254", "442/156/250/436/296"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "442/156/250/436/245"), (some "443/158/344/433/152/0"), (some ⟨2016, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/158/344/433/152/0", ⟨2016, 7, 20, by decide +kernel⟩, ⟨["442/156/250/436/240", "442/156/250/436/245", "442/156/250/436/250", "442/156/250/436/254", "442/156/250/436/296"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "442/156/250/436/250"), (some "443/158/344/433/152/0"), (some ⟨2016, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/158/344/433/152/0", ⟨2016, 7, 20, by decide +kernel⟩, ⟨["442/156/250/436/240", "442/156/250/436/245", "442/156/250/436/250", "442/156/250/436/254", "442/156/250/436/296"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 20, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
