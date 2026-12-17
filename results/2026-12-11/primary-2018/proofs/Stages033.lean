import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/549/124/252"), (some "557/143/453/545/135/509"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/364"), (some "557/143/453/545/135/512"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/453/545/135/512", ⟨2021, 7, 5, by decide +kernel⟩, ⟨["556/139/1/549/124/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/0/426"), (some "557/143/402/545/135/494"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/402/545/135/494", ⟨2021, 4, 6, by decide +kernel⟩, ⟨["556/139/1/549/0/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/197"), (some "557/143/402/545/135/500"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/460"), (some "557/143/402/545/135/500/520"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/32"), (some "557/143/402/545/135/500/521"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/76"), (some "557/143/402/545/135/500/522"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/164"), (some "557/143/402/545/135/500/523"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/197"), (some "557/143/402/545/135/500/559"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/208"), (some "557/143/402/545/135/500/560"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/219"), (some "557/143/402/545/135/500/561"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/241"), (some "557/143/402/545/135/500/562"), (some ⟨2021, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/549/230"), (some "557/140/450/545/135/494"), (some ⟨2019, 3, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/286"), (some "557/140/450/545/135/500"), (some ⟨2019, 3, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/297"), (some "557/140/450/545/135/503"), (some ⟨2019, 3, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "557/139/52/545/252/494"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "556/139/1/549/252/460"), (some "557/139/52/545/135/494"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/52/545/135/494", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["556/139/1/549/252/460", "556/139/1/549/252/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/252/1"), (some "557/139/52/545/135/494"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/52/545/135/494", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["556/139/1/549/252/460", "556/139/1/549/252/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/364"), (some "557/139/52/545/135/500"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/52/545/135/500", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["556/139/1/549/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/412"), (some "557/139/52/545/135/503"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/52/545/135/503", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["556/139/1/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/1"), (some "557/139/52/545/135/506"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/52/545/135/506", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["556/139/1/549/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨none, (some "557/139/52/545/135/509"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/52/545/135/509", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["556/139/1/549/102/364", "556/139/1/549/102/412", "556/139/1/549/102/426/500"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "556/139/1/549/113/0"), (some "557/139/52/545/252/500"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/113/440"), (some "557/139/52/545/135/512"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/52/545/135/512", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["556/139/1/549/113/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/549/136"), (some "557/139/3/545/135/500"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/197"), (some "557/139/52/545/135/515"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/308"), (some "557/139/492/545/252"), (some ⟨2018, 9, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/139/492/545/252", ⟨2018, 9, 8, by decide +kernel⟩, ⟨["556/139/1/549/308"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/1/548/0/539/0"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/135"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/252"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/364"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/412"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/426"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/440"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/460"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/479"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/548/0/539/1"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/18"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/32"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/47"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/0/539/64"), (some "557/139/6/545/135/536"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/536", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/135/539/0"), (some "557/139/6/545/135/538"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/538", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/135/539/135"), (some "557/139/6/545/135/538"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/538", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/135/539/252"), (some "557/139/6/545/135/538"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/538", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/135/539/364"), (some "557/139/6/545/135/538"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/6/545/135/538", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["556/139/1/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/252/539/440"), (some "557/139/52/545/135/515/520"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/479"), (some "557/139/52/545/135/515/521"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/1"), (some "557/139/52/545/135/515/521"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "557/139/52/545/135/515/522"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "556/139/1/548/252/539/64/135/500"), (some "557/139/52/545/135/515/523"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/64/135/506"), (some "557/139/52/545/135/515/523"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/64/252/500"), (some "557/139/52/545/135/515/523"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/64/252/506"), (some "557/139/52/545/135/515/523"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/89"), (some "557/139/52/545/135/515/559"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/102"), (some "557/139/52/545/135/515/559"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/113"), (some "557/139/52/545/135/515/559"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/124"), (some "557/139/52/545/135/515/559"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/136"), (some "557/139/52/545/135/515/559"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "557/139/52/545/135/515/560"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 2),
  (⟨(some "556/139/1/548/252/539/253/500"), (some "557/139/52/545/135/515/560"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/548/252/539/264"), (some "557/139/52/545/135/515/561"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/275"), (some "557/139/52/545/135/515/561"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/0"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/135"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/252"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/364"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/426"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/18"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/47/503"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "556/139/1/548/252/539/175"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/548/252/539/186"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/252/539/230"), (some "557/139/6/545/135/542"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/548/364/539/0"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/135"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/252"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/364"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/412"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/426"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/440"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/460"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/479"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/1"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/548/364/539/18"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/32"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/47"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/64"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/76"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/89"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/102"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/113"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/124"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/136"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/153"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/548/364/539/164"), (some "557/139/10/545/135/500"), (some ⟨2018, 10, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/139/10/545/135/500", ⟨2018, 10, 6, by decide +kernel⟩, ⟨["556/139/1/548/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 6, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
