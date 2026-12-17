import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/1/428/308"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/1/428/322"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/8"), (some "443/166/357/392/152/398"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/23/257"), (some "443/164/3/392/257/394"), (some ⟨2021, 9, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/23/287"), (some "443/164/3/392/257/394"), (some ⟨2021, 9, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/23/308"), (some "443/164/3/392/257/394"), (some ⟨2021, 9, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/23/322"), (some "443/164/3/392/257/394"), (some ⟨2021, 9, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/12"), (some "443/157/386/392/152/396/408"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/396/408", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/12", "442/156/32/435/18/428/14"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/14"), (some "443/157/386/392/152/396/408"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/396/408", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/12", "442/156/32/435/18/428/14"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/20"), (some "443/157/386/392/152/396/409"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/396/409", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/20", "442/156/32/435/18/428/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/22"), (some "443/157/386/392/152/396/409"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/396/409", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/20", "442/156/32/435/18/428/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/23/0"), (some "443/157/386/392/152/396/410"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/396/410", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/23/0", "442/156/32/435/18/428/23/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/23/152"), (some "443/157/386/392/152/396/410"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/396/410", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/23/0", "442/156/32/435/18/428/23/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/25"), (some "443/157/386/392/152/396/411"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/152/396/411", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/25"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/23/257"), (some "443/157/386/392/257/394"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/257/394", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/23/257", "442/156/32/435/18/428/23/287", "442/156/32/435/18/428/23/308", "442/156/32/435/18/428/23/322"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/23/287"), (some "443/157/386/392/257/394"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/257/394", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/23/257", "442/156/32/435/18/428/23/287", "442/156/32/435/18/428/23/308", "442/156/32/435/18/428/23/322"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/23/308"), (some "443/157/386/392/257/394"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/257/394", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/23/257", "442/156/32/435/18/428/23/287", "442/156/32/435/18/428/23/308", "442/156/32/435/18/428/23/322"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/23/322"), (some "443/157/386/392/257/394"), (some ⟨2015, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/386/392/257/394", ⟨2015, 4, 15, by decide +kernel⟩, ⟨["442/156/32/435/18/428/23/257", "442/156/32/435/18/428/23/287", "442/156/32/435/18/428/23/308", "442/156/32/435/18/428/23/322"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/310"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/311"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/312"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/314"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/315"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/317"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/318"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/320"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/321"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/323"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/324"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/325"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/326"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/328"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/329"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/330"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/331"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/333"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/334"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/336"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/337"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/339"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/340"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/341"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/342"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/343"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/345"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/348"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/349"), (some "443/157/281/392/152/404/408"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/354"), (some "443/157/281/392/152/404/409"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/356"), (some "443/157/281/392/152/404/409"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/353"), (some "443/157/281/392/257/394"), (some ⟨2015, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/157/281/392/257/394", ⟨2015, 3, 8, by decide +kernel⟩, ⟨["442/156/32/435/18/428/353"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/0"), (some "443/157/281/392/287/402/408"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/322"), (some "443/157/281/392/287/402/409"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/18"), (some "443/157/281/392/287/402/410"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/105"), (some "443/157/281/392/287/402/411"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/297"), (some "443/157/281/392/287/402/412"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/192"), (some "443/157/281/392/287/402/444"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/204"), (some "443/157/281/392/287/402/444"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/217/389"), (some "443/157/281/392/287/402/445"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/217/394"), (some "443/157/281/392/287/402/445"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/217/396"), (some "443/157/281/392/287/402/445"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/245"), (some "443/157/281/392/287/402/446"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/250"), (some "443/157/281/392/287/402/446"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/254"), (some "443/157/281/392/287/402/446"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/261"), (some "443/157/281/392/287/402/447"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/300"), (some "443/157/281/392/287/402/450"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/306/0"), (some "443/157/281/392/287/402/451"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/306/152"), (some "443/157/281/392/287/402/451"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/309"), (some "443/157/281/392/287/402/452"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/378"), (some "443/157/281/392/308/398/408"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/0"), (some "443/157/281/392/308/398/409"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/257"), (some "443/157/281/392/308/398/409"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/287"), (some "443/157/281/392/308/398/409"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/381/308"), (some "443/157/281/392/308/398/409"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/322"), (some "443/157/281/392/308/398/409"), (some ⟨2015, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/152"), (some "449/156/252/392/152/404/408"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/335"), (some "449/156/252/392/152/404/409"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/352"), (some "449/156/252/392/152/404/410"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/369"), (some "449/156/252/392/152/404/411"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/90"), (some "449/156/252/392/152/404/412"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/1"), (some "449/156/252/392/152/404/444"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/52"), (some "449/156/252/392/152/404/445"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/64"), (some "449/156/252/392/152/404/446"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/78/287/389"), (some "449/156/252/392/152/404/447"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/78/287/396"), (some "449/156/252/392/152/404/447"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/122"), (some "449/156/252/392/152/404/450"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/137"), (some "449/156/252/392/152/404/451"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/152"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/335"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/352"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/369"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/1"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/52"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/64"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/78/287"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/90"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/122"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
