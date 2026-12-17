import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "443/156/97/392/308/152/417"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/308/152/419"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/288"), (some "443/156/97/392/308/152/421"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/297"), (some "443/156/97/392/308/152/425"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/308/152/427"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/300/394"), (some "443/156/97/392/308/152/431"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/306"), (some "443/156/97/392/308/152/432"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/314/394"), (some "443/156/97/392/308/152/434"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/315/0"), (some "443/156/97/392/308/152/438"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/315/257"), (some "443/156/97/392/308/152/438"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/315/308"), (some "443/156/97/392/308/152/438"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/317/394"), (some "443/156/97/392/308/152/439"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "443/156/97/392/308/152/444"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/308/152/448"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/308/152/450"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/324"), (some "443/156/97/392/308/152/464"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/308/152/465"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/335/389"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/152/308"), (some "443/156/97/392/335/389"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/390"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/257/257"), (some "443/156/97/392/335/394"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/395"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/335/396"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/314/389"), (some "443/156/97/392/335/397"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/335/389"), (some "443/156/97/392/335/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/315/152"), (some "443/156/97/392/335/399"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/315/287"), (some "443/156/97/392/335/399"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/315/322"), (some "443/156/97/392/335/399"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/352/389"), (some "443/156/97/392/335/400"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/317/389"), (some "443/156/97/392/335/401"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/369/389"), (some "443/156/97/392/335/402"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/403"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/1"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/18"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/32"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/52"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/64"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/78"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/90"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/105"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/122"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/137"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/153"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/179"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/192"), (some "443/156/97/392/335/404"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/405"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/217/389"), (some "443/156/97/392/335/406"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/321/389"), (some "443/156/97/392/335/407"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/232/389"), (some "443/156/97/392/335/408"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/409"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/240"), (some "443/156/97/392/335/413"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/414"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/245/389"), (some "443/156/97/392/335/415"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/328/152"), (some "443/156/97/392/335/416"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/328/257"), (some "443/156/97/392/335/416"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/417"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/329"), (some "443/156/97/392/335/418"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/330"), (some "443/156/97/392/335/418"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/331"), (some "443/156/97/392/335/418"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/258/389"), (some "443/156/97/392/335/419"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/333"), (some "443/156/97/392/335/420"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/261/394"), (some "443/156/97/392/335/421"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/340/287"), (some "443/156/97/392/335/424"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/265"), (some "443/156/97/392/335/425"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/266"), (some "443/156/97/392/335/425"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/341/389"), (some "443/156/97/392/335/426"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/427"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/342"), (some "443/156/97/392/335/430"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/272"), (some "443/156/97/392/335/431"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/275"), (some "443/156/97/392/335/431"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/432"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/335/434"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/435/335/428/285/394"), (some "443/156/97/392/335/438"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/294/389"), (some "443/156/97/392/335/439"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/296"), (some "443/156/97/392/335/444"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/448"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/300/389"), (some "443/156/97/392/335/450"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/156/97/392/335/464"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/156/97/392/335/465"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/322/435/335/428/308/322"), (some "443/156/97/392/352/389"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/305/152"), (some "443/156/97/392/352/394"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/321"), (some "443/156/97/392/352/396"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/323/287"), (some "443/156/97/392/352/398"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/435/335/428/333"), (some "443/156/97/392/352/400"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/0"), (some "443/156/366/392/322/389"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/152"), (some "443/156/366/392/322/394"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/257"), (some "443/156/366/392/322/394"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/0"), (some "449/157/124/392/152"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/18/436/1"), (some "443/156/49/392/152/389"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/49/392/152/389", ⟨2014, 6, 1, by decide +kernel⟩, ⟨["442/156/18/436/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/18/436/18"), (some "443/157/288/392/152/413"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/288/392/152/413", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["442/156/18/436/18"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/18/436/32"), (some "443/157/288/392/152/415"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/288/392/152/415", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["442/156/18/436/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/18/436/52"), (some "443/157/288/392/152/417"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/288/392/152/417", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["442/156/18/436/52"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/18/436/64"), (some "443/156/49/392/152/394"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/49/392/152/394", ⟨2014, 6, 1, by decide +kernel⟩, ⟨["442/156/18/436/64"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/18/436/78"), (some "443/157/288/392/152/419"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/288/392/152/419", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["442/156/18/436/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/18/436/90"), (some "443/157/288/392/152/421"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/288/392/152/421", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["442/156/18/436/90"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/18/436/105"), (some "443/157/288/392/152/425"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/288/392/152/425", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["442/156/18/436/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
