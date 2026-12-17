import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/32/539/197"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/208"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/208"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/219"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/230"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/241"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/253"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/253"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/264"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/275"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/286"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/460"), (some "557/139/37/545/135/517/520"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/517/520", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/32/539/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/32/539/1"), (some "557/139/37/545/135/517/521"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/517/521", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/32/539/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/0/412"), (some "557/139/37/545/135/494"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/494", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/0/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/0/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/135/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/135/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/135/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/135/364"), (some "557/139/37/545/135/500"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/500", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/135/364", "556/139/412/549/135/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/135/412"), (some "557/139/37/545/135/500"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/500", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/135/364", "556/139/412/549/135/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/135/426"), (some "557/139/37/545/135/503"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/503", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/135/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/135/440"), (some "557/139/37/545/135/506"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/506", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/135/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/252/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/252/135"), (some "557/139/37/545/135/509"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/509", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/252/135", "556/139/412/549/252/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/252/252"), (some "557/139/37/545/135/509"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/509", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/252/135", "556/139/412/549/252/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/252/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/252/412"), (some "557/139/37/545/135/512"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/512", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/252/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/252/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/252/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/364/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/364/135"), (some "557/139/37/545/135/515"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/515", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/364/135", "556/139/412/549/364/252", "556/139/412/549/364/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/364/252"), (some "557/139/37/545/135/515"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/515", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/364/135", "556/139/412/549/364/252", "556/139/412/549/364/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/364/364"), (some "557/139/37/545/135/515"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/515", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/364/135", "556/139/412/549/364/252", "556/139/412/549/364/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/412/0"), (some "557/139/37/545/135/518"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/518", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/412/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/412/135"), (some "557/139/37/545/135/520"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/520", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/412/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/412/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/426/0"), (some "557/139/37/545/135/525"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/525", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/426/0", "556/139/412/549/426/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/426/135"), (some "557/139/37/545/135/525"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/525", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/426/0", "556/139/412/549/426/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/440/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/440/135"), (some "557/139/37/545/135/527"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/527", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/440/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/440/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/440/364"), (some "557/139/37/545/135/529"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/529", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/440/364", "556/139/412/549/440/412", "556/139/412/549/440/426", "556/139/412/549/440/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/440/412"), (some "557/139/37/545/135/529"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/529", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/440/364", "556/139/412/549/440/412", "556/139/412/549/440/426", "556/139/412/549/440/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/440/426"), (some "557/139/37/545/135/529"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/529", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/440/364", "556/139/412/549/440/412", "556/139/412/549/440/426", "556/139/412/549/440/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/440/440"), (some "557/139/37/545/135/529"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/529", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/440/364", "556/139/412/549/440/412", "556/139/412/549/440/426", "556/139/412/549/440/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/440/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/440/479"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/460/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/460/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/460/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/460/412"), (some "557/139/37/545/135/531"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/531", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/460/412", "556/139/412/549/460/426", "556/139/412/549/460/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/460/426"), (some "557/139/37/545/135/531"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/531", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/460/412", "556/139/412/549/460/426", "556/139/412/549/460/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/460/440"), (some "557/139/37/545/135/531"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/531", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/460/412", "556/139/412/549/460/426", "556/139/412/549/460/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/479/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/479/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/479/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/479/135"), (some "557/139/37/545/135/533"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/479/252"), (some "557/139/37/545/135/533"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/479/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/479/412"), (some "557/139/37/545/135/536"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/536", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/479/412", "556/139/412/549/479/426", "556/139/412/549/479/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/479/426"), (some "557/139/37/545/135/536"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/536", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/479/412", "556/139/412/549/479/426", "556/139/412/549/479/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/479/440"), (some "557/139/37/545/135/536"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/536", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/479/412", "556/139/412/549/479/426", "556/139/412/549/479/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/479/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/479/479"), (some "557/139/37/545/135/538"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/538", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/479/479"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/1"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/1"), (some "557/139/37/545/135/542"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/18/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/18/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/18/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/18/252"), (some "557/139/37/545/135/544"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/544", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/18/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/18/364"), (some "557/139/37/545/135/547"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/547", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/18/364", "556/139/412/549/18/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/18/426"), (some "557/139/37/545/135/547"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/547", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/18/364", "556/139/412/549/18/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/32"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/0/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/0/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/0/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/0/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/426"), (some "534/144/108/498/135"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/440"), (some "534/144/108/498/135"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/460"), (some "534/144/108/498/135"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/426"), (some "534/144/13/498/135/494"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"534/144/13/498/135/494", ⟨2022, 3, 15, by decide +kernel⟩, ⟨["556/139/1/549/124/426"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/1/549/124/440"), (some "534/144/13/498/135/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/460"), (some "534/144/13/498/135/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/479"), (some "534/144/13/498/135/503"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"534/144/13/498/135/503", ⟨2022, 3, 15, by decide +kernel⟩, ⟨["556/139/1/549/124/479"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 15, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/1/549/113/0"), (some "557/144/414/545/135/494"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/113/135"), (some "557/144/414/545/135/494"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/135"), (some "557/144/414/545/135/500"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/124/252"), (some "557/144/414/545/135/500"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/113/0"), (some "557/143/453/545/135/494"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/143/453/545/135/494", ⟨2021, 7, 5, by decide +kernel⟩, ⟨["556/139/1/549/113/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/1/549/113/135"), (some "557/143/453/545/135/500"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/1/549/113/252"), (some "557/143/453/545/135/503"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/453/545/135/503", ⟨2021, 7, 5, by decide +kernel⟩, ⟨["556/139/1/549/113/252", "556/139/1/549/113/364", "556/139/1/549/113/412", "556/139/1/549/113/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/113/364"), (some "557/143/453/545/135/503"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/453/545/135/503", ⟨2021, 7, 5, by decide +kernel⟩, ⟨["556/139/1/549/113/252", "556/139/1/549/113/364", "556/139/1/549/113/412", "556/139/1/549/113/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/113/412"), (some "557/143/453/545/135/503"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/453/545/135/503", ⟨2021, 7, 5, by decide +kernel⟩, ⟨["556/139/1/549/113/252", "556/139/1/549/113/364", "556/139/1/549/113/412", "556/139/1/549/113/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/113/426"), (some "557/143/453/545/135/503"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/453/545/135/503", ⟨2021, 7, 5, by decide +kernel⟩, ⟨["556/139/1/549/113/252", "556/139/1/549/113/364", "556/139/1/549/113/412", "556/139/1/549/113/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "556/139/1/549/124/0"), (some "557/143/453/545/135/506"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"557/143/453/545/135/506", ⟨2021, 7, 5, by decide +kernel⟩, ⟨["556/139/1/549/124/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/1/549/124/135"), (some "557/143/453/545/135/509"), (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
