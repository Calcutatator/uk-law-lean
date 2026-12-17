import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/21/456/1"), (some "462/155/336/453/150/0/434"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/21"), (some "462/155/336/453/150/0/435"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/42"), (some "462/155/336/453/150/0/440"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/0/150"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/150"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/256"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/293"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/312"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/332"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/353"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/372"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/396"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/42/456/1"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/21"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/42"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/62"), (some "462/155/309/453/256/422"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/151"), (some "462/155/309/453/256/427"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/280"), (some "462/155/383/453/150"), (some ⟨2017, 8, 18, by decide +kernel⟩), none, .whole⟩, [⟨"462/155/383/453/150", ⟨2017, 8, 18, by decide +kernel⟩, ⟨["461/154/42/456/280"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/42/455/256"), (some "462/155/309/453/256/427"), (some ⟨2017, 10, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/0/0"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/456/0/256"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/0"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/150"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/256"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/42/455/0/449/293"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/312"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/332"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/353"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/372"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/396"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/1"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/21"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/42"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/62"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/80"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/91"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/42/455/0/449/102"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/113"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/126"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/138"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/151"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/455/0/449/173"), (some "462/155/309/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/155/309/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/42/456/0/0", "461/154/42/456/0/256", "461/154/42/455/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/42/456/184"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/456/195"), (some "462/155/274/453/150/427"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/427", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/456/219"), (some "462/155/274/453/150/429"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/429", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/0"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/150"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/256"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/42/455/293/449/293"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/312"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/332"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/353"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/372"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/396"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/1"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/293/449/21"), (some "462/155/274/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/274/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/42/456/184", "461/154/42/455/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/456/278"), (some "462/155/354/453/150/422"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/354/453/150/422", ⟨2017, 2, 1, by decide +kernel⟩, ⟨["461/154/42/456/278"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/456/295"), (some "462/155/354/453/150/427"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/354/453/150/427", ⟨2017, 2, 1, by decide +kernel⟩, ⟨["461/154/42/456/295"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/332/449/0"), (some "462/155/354/453/150/429"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/354/453/150/429", ⟨2017, 2, 1, by decide +kernel⟩, ⟨["461/154/42/455/332/449/0", "461/154/42/455/332/449/150", "461/154/42/455/332/449/256", "461/154/42/455/332/449/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/332/449/150"), (some "462/155/354/453/150/429"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/354/453/150/429", ⟨2017, 2, 1, by decide +kernel⟩, ⟨["461/154/42/455/332/449/0", "461/154/42/455/332/449/150", "461/154/42/455/332/449/256", "461/154/42/455/332/449/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 1, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/42/455/332/449/256"), (some "462/155/354/453/150/429"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/354/453/150/429", ⟨2017, 2, 1, by decide +kernel⟩, ⟨["461/154/42/455/332/449/0", "461/154/42/455/332/449/150", "461/154/42/455/332/449/256", "461/154/42/455/332/449/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/455/332/449/293"), (some "462/155/354/453/150/429"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/354/453/150/429", ⟨2017, 2, 1, by decide +kernel⟩, ⟨["461/154/42/455/332/449/0", "461/154/42/455/332/449/150", "461/154/42/455/332/449/256", "461/154/42/455/332/449/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/42/456/289"), (some "462/154/351/425/293/422"), (some ⟨2016, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/294"), (some "462/154/351/425/293/427"), (some ⟨2016, 7, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/113"), (some "462/154/351/425/256/422"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/138"), (some "462/154/351/425/256/427"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/173"), (some "462/154/351/425/256/429"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/234"), (some "462/154/351/425/150/422"), (some ⟨2016, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/42/456/238"), (some "462/154/351/425/150/427"), (some ⟨2016, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/62/456/0"), (some "462/154/56/453/150/422"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "461/154/62/456/150"), (some "462/154/56/453/150/427"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "461/154/62/456/256"), (some "462/154/56/453/150/429"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/62/456/293"), (some "462/154/56/453/150/430"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "461/154/62/456/312"), (some "462/154/56/453/150/431"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "461/154/80/455/293/449/21"), (some "462/157/28/453/150/332"), (some ⟨2021, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/126"), (some "462/157/28/453/150/332"), (some ⟨2021, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/184/312"), (some "462/157/28/453/150/332"), (some ⟨2021, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/21"), (some "462/157/28/453/150/353"), (some ⟨2021, 12, 7, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/126"), (some "462/157/28/453/150/353"), (some ⟨2021, 12, 7, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/184/312"), (some "462/157/28/453/150/353"), (some ⟨2021, 12, 7, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/456/173"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/456/173"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/456/173"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/456/173"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/0"), (some "462/155/300/453/150/430"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/300/453/150/430", ⟨2017, 3, 1, by decide +kernel⟩, ⟨["461/154/80/456/62", "461/154/80/455/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/80/455/150/449/150"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/256"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/293"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 2),
  (⟨(some "461/154/80/455/150/449/396/256"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/396/312"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/1"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/42"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/62"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/80"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/138"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
