import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/173/256"), (some "462/156/408/453/150/0/427"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/427", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/456/173"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/173/0"), (some "462/156/346/453/256/433/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/173/150"), (some "462/156/346/453/256/433/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/173/256"), (some "462/156/346/453/256/433/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/173/293"), (some "462/156/346/453/256/433/436"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/173/312"), (some "462/156/346/453/256/433/436"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/173/332"), (some "462/156/346/453/256/433/436"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/184"), (some "462/156/346/453/256/434"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/195"), (some "462/156/346/453/256/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/207"), (some "462/156/346/453/372/427"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/219"), (some "462/156/346/453/372/429"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/234"), (some "462/156/346/453/256/440"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
