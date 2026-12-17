import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/197/372"), (some "462/156/346/453/21/427/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/197/396/422"), (some "462/156/53/453/256/433"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/197/396/422"), (some "462/156/408/453/256/431"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/197/396/422"), (some "462/156/391/453/256/431"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/197/396/422"), (some "462/156/391/453/293/429"), (some ⟨2018, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/197/396/422"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/197/396/427"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/198"), (some "462/155/73/453/150/433"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/199/0"), (some "462/155/386/453/150/431"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/199/0"), (some "462/155/73/453/150/434"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/199/150"), (some "462/155/386/453/150/431"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/199/256"), (some "462/155/386/453/150/431"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/199/293"), (some "462/155/386/453/150/431"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/199/312"), (some "462/155/386/453/150/431"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/199/332"), (some "462/155/386/453/150/431"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/155/73/453/150/435"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "462/155/386/453/150/432"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/219/456/200/150/430"), (some "462/156/391/453/256/432"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/391/453/256/432", ⟨2018, 8, 22, by decide +kernel⟩, ⟨["461/154/219/456/200"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/456/200/150/431"), (some "462/156/391/453/256/432"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/391/453/256/432", ⟨2018, 8, 22, by decide +kernel⟩, ⟨["461/154/219/456/200"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/456/200/150/430"), (some "462/156/346/453/21/429/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/200/150/431"), (some "462/156/346/453/21/429/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/200/1"), (some "462/155/386/453/150/432"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/200/21"), (some "462/155/386/453/150/432"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/155/73/453/150/440"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/201/312"), (some "462/155/386/453/150/433"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/386/453/150/433", ⟨2017, 9, 1, by decide +kernel⟩, ⟨["461/154/219/456/201/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/456/201/332"), (some "462/156/346/453/21/430"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/202"), (some "462/155/386/453/150/434"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/386/453/150/434", ⟨2017, 9, 1, by decide +kernel⟩, ⟨["461/154/219/456/202"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/456/203"), (some "462/155/73/453/150/441"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/155/73/453/150/442"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/219/456/204/332/427"), (some "462/156/391/453/150/467"), (some ⟨2018, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/391/453/150/467", ⟨2018, 7, 25, by decide +kernel⟩, ⟨["461/154/219/456/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/456/204/332/429"), (some "462/156/391/453/150/467"), (some ⟨2018, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/391/453/150/467", ⟨2018, 7, 25, by decide +kernel⟩, ⟨["461/154/219/456/204"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/456/205"), (some "462/155/73/453/150/443"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/208"), (some "462/155/386/453/150/435"), (some ⟨2017, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/155/386/453/150/435", ⟨2017, 9, 1, by decide +kernel⟩, ⟨["461/154/219/456/208"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/209"), (some "462/155/73/453/150/444"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/210"), (some "462/156/75/453/150"), (some ⟨2018, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/427"), (some "462/156/346/453/21/431/435"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/211/0/429"), (some "462/156/391/453/256/433/435"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/429"), (some "462/156/346/453/21/431/436"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/429"), (some "462/156/273/453/150/429/435"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/430"), (some "462/156/53/453/256/434"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/431"), (some "462/156/53/453/256/434"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/432"), (some "462/156/346/453/21/431/437"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/433"), (some "462/156/408/453/150/0/429"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/434"), (some "462/156/391/453/256/433/436"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/434"), (some "462/156/346/453/21/431/438"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/434"), (some "462/156/273/453/150/429/436"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/435"), (some "462/156/391/453/256/433/437"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/435"), (some "462/156/391/453/293/430"), (some ⟨2018, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/211/0/435"), (some "462/156/346/453/21/431/463"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/435"), (some "462/156/273/453/150/429/437"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/0/440"), (some "462/156/346/453/21/431/464"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/150/422"), (some "462/156/391/453/256/434"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/150/422"), (some "462/156/273/453/150/429/438"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/256"), (some "462/156/273/453/150/429/463"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/293"), (some "462/156/273/453/150/429/464"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/312/422"), (some "462/156/346/453/21/431/465"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/312/432"), (some "462/156/346/453/21/431/465"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/312/427"), (some "462/156/273/453/150/429/465"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/312/429"), (some "462/156/273/453/150/429/465"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/312/430"), (some "462/156/391/453/256/435"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/211/312/431"), (some "462/156/391/453/256/435"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/211/332"), (some "462/156/273/453/150/429/466"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/212"), (some "462/154/50/453/150/444"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/50/453/150/444", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/456/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 30, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/456/213"), (some "462/156/273/453/150/430"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/214"), (some "462/155/73/453/150/447"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/215"), (some "462/155/73/453/150/448"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/216"), (some "462/156/53/453/150/433"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/53/453/150/433", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/456/216"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/216"), (some "462/156/53/453/256/435"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/53/453/256/435", ⟨2018, 12, 5, by decide +kernel⟩, ⟨["461/154/219/456/216"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/456/216"), (some "462/156/408/453/150/0/430"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/430", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/456/216"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/216"), (some "462/156/408/453/256/432"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/256/432", ⟨2018, 9, 26, by decide +kernel⟩, ⟨["461/154/219/456/216"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/216"), (some "462/156/346/453/332/422"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/216"), (some "462/156/346/453/42/430"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/217"), (some "462/156/346/453/42/422"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/217"), (some "462/156/273/453/150/431"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/217"), (some "462/154/50/453/150/447"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/50/453/150/447", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/456/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/220"), (some "462/155/73/453/150/451"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/221"), (some "462/155/73/453/150/452"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/222"), (some "462/156/273/453/150/432"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/156/273/453/150/433"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/219/456/223/256"), (some "462/155/73/453/150/454"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/223/293"), (some "462/155/73/453/150/454"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/223/312"), (some "462/155/73/453/150/454"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/223/332"), (some "462/155/73/453/150/454"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/224"), (some "462/156/273/453/150/434"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/225"), (some "462/156/273/453/150/435"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/226"), (some "462/156/273/453/150/440"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/227"), (some "462/156/273/453/150/441"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/228"), (some "462/156/273/453/150/442"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/229"), (some "462/156/346/453/42/427"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/239/0"), (some "462/156/408/453/150/0/433"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/239/0"), (some "462/156/391/453/150/469"), (some ⟨2018, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/391/453/150/469", ⟨2018, 7, 25, by decide +kernel⟩, ⟨["461/154/219/455/396/449/332", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/239/0"), (some "462/154/50/453/150/448"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/50/453/150/448", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["461/154/219/455/396/449/256", "461/154/219/455/396/449/293", "461/154/219/455/396/449/312", "461/154/219/455/396/449/372", "461/154/219/455/396/449/396", "461/154/219/456/239/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/53/453/256/440"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/53/453/256/440", ⟨2018, 12, 5, by decide +kernel⟩, ⟨["461/154/219/456/240/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/408/453/150/0/431"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/431", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/456/240/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/408/453/256/434"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/408/453/293/427"), (some ⟨2018, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
