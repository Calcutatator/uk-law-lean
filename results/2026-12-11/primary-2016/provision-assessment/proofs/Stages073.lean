import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/372/449/126"), (some "462/156/346/453/332/427/438"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/138"), (some "462/156/346/453/332/427/438"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/268"), (some "462/156/346/453/332/427/439"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/151/0"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/151/150"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/151/256"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/173/0"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/173/150"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/173/256"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/184/0"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/184/150"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/184/256"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/372/449/195/0"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/195/150"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/102/0"), (some "462/156/346/453/42/431/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/151/0"), (some "462/156/346/453/42/431/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/151/150"), (some "462/156/346/453/42/431/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/173/0"), (some "462/156/346/453/42/431/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/173/150"), (some "462/156/346/453/42/431/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/184/0"), (some "462/156/346/453/42/431/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/195/0"), (some "462/156/346/453/42/431/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/219"), (some "462/156/346/453/42/431/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/238"), (some "462/156/346/453/42/431/438"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/247"), (some "462/156/346/453/42/431/438"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/372/449/250"), (some "462/156/346/453/42/431/438"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/257"), (some "462/156/346/453/42/431/438"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/262"), (some "462/156/346/453/42/431/438"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/263"), (some "462/156/346/453/42/431/438"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/396/449/353"), (some "462/156/408/453/150/0/433"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/396/449/332"), (some "462/156/391/453/150/469"), (some ⟨2018, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/391/453/150/469", ⟨2018, 7, 25, by decide +kernel⟩, ⟨["461/154/219/455/396/449/332", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/396/449/0"), (some "462/156/346/453/42/432/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/396/449/1"), (some "462/156/346/453/42/432/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/396/449/256"), (some "462/154/50/453/150/448"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/50/453/150/448", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/455/396/449/256", "461/154/219/455/396/449/293", "461/154/219/455/396/449/312", "461/154/219/455/396/449/372", "461/154/219/455/396/449/396", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/396/449/293"), (some "462/154/50/453/150/448"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/50/453/150/448", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/455/396/449/256", "461/154/219/455/396/449/293", "461/154/219/455/396/449/312", "461/154/219/455/396/449/372", "461/154/219/455/396/449/396", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/396/449/312"), (some "462/154/50/453/150/448"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/50/453/150/448", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/455/396/449/256", "461/154/219/455/396/449/293", "461/154/219/455/396/449/312", "461/154/219/455/396/449/372", "461/154/219/455/396/449/396", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/396/449/372"), (some "462/154/50/453/150/448"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/50/453/150/448", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/455/396/449/256", "461/154/219/455/396/449/293", "461/154/219/455/396/449/312", "461/154/219/455/396/449/372", "461/154/219/455/396/449/396", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/396/449/396"), (some "462/154/50/453/150/448"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/50/453/150/448", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/455/396/449/256", "461/154/219/455/396/449/293", "461/154/219/455/396/449/312", "461/154/219/455/396/449/372", "461/154/219/455/396/449/396", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/1/449/347"), (some "462/156/53/453/256/442/435"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/256/442/435", ⟨2018, 12, 5, by decide +kernel⟩, ⟨["461/154/219/455/1/449/347"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/349"), (some "462/156/53/453/256/442/436"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/256/442/436", ⟨2018, 12, 5, by decide +kernel⟩, ⟨["461/154/219/455/1/449/349"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/354"), (some "462/156/53/453/256/442/437"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/256/442/437", ⟨2018, 12, 5, by decide +kernel⟩, ⟨["461/154/219/455/1/449/354"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/305"), (some "462/156/408/453/150/0/434/435"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/434/435", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/455/1/449/305"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/1/450/372"), (some "462/156/408/453/150/0/434/436"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/303"), (some "462/156/408/453/256/434"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/303"), (some "462/156/408/453/293/422"), (some ⟨2018, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/450/372"), (some "462/156/408/453/293/427"), (some ⟨2018, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/312"), (some "462/156/408/453/312/422"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/422", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/332/256"), (some "462/156/408/453/312/427"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/427", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/332/256", "461/154/219/455/1/449/332/332", "461/154/219/455/1/449/332/353"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/332/332"), (some "462/156/408/453/312/427"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/427", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/332/256", "461/154/219/455/1/449/332/332", "461/154/219/455/1/449/332/353"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/1/449/332/353"), (some "462/156/408/453/312/427"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/427", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/332/256", "461/154/219/455/1/449/332/332", "461/154/219/455/1/449/332/353"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/278"), (some "462/156/408/453/312/429"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/429", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/278"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/284"), (some "462/156/408/453/312/430"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/430", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/284"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/294"), (some "462/156/408/453/312/431"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/431", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/294"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/303"), (some "462/156/408/453/312/432"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/408/453/312/432", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/303"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/455/1/449/308"), (some "462/156/408/453/312/433"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/433", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/449/311"), (some "462/156/408/453/312/434"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/312/434", ⟨2018, 12, 27, by decide +kernel⟩, ⟨["461/154/219/455/1/449/311"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 27, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/1/450/372"), (some "462/156/408/453/312/435"), (some ⟨2018, 12, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/418"), (some "462/156/391/453/256/441"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/391/453/256/441", ⟨2018, 8, 22, by decide +kernel⟩, ⟨["461/154/219/455/1/449/418"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/1/450/372"), (some "462/156/391/453/256/442"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/340"), (some "462/156/391/453/293/431"), (some ⟨2018, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/391/453/293/431", ⟨2018, 11, 1, by decide +kernel⟩, ⟨["461/154/219/455/1/449/340", "461/154/219/456/240/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/1/449/0"), (some "462/156/346/453/42/433/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/1/449/150"), (some "462/156/346/453/42/433/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/256"), (some "462/156/346/453/42/433/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/293"), (some "462/156/346/453/42/433/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/332/293"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/332/312"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/353"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/372"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/396"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/1"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/21"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/42"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/62"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/1/449/80"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/91"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/102"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/113"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/126"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/138"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/151"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/173"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/184"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/195"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/207"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/219"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/1/449/234"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/238"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/247"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/250"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/257"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/262"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/263"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/268"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/272"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/275"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/280"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/1/449/289"), (some "462/156/346/453/42/433/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
