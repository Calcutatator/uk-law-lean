import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/426/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/426/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/426/539/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/440/539/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/440/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/440/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/440/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/460/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/479"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/460/539/1"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/479/539/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/479"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/479/539/1"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/412/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/412/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/412/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/1/539/479"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/18"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/32/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/32/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/32/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/47/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/47/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/47/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/47/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/64"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/89/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/0"), (some "557/139/37/545/135/511/520"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/511/520", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/1/539/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/1/539/364"), (some "557/139/37/545/135/511/521"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/412/252"), (some "557/139/37/545/135/511/522"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/1"), (some "557/139/37/545/135/511/523"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/511/523", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/1/539/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/1/539/89/0"), (some "557/139/37/545/135/511/524"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/511/524", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/1/539/89/0", "556/139/412/548/1/539/89/135", "556/139/412/548/1/539/89/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/1/539/89/135"), (some "557/139/37/545/135/511/524"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/511/524", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/1/539/89/0", "556/139/412/548/1/539/89/135", "556/139/412/548/1/539/89/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/1/539/89/252"), (some "557/139/37/545/135/511/524"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/511/524", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/1/539/89/0", "556/139/412/548/1/539/89/135", "556/139/412/548/1/539/89/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/1/539/18"), (some "557/139/37/545/135/511/559"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/32/135"), (some "557/139/37/545/135/511/560"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/32/252"), (some "557/139/37/545/135/511/560"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/47/135"), (some "557/139/37/545/135/511/561"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/1/539/76"), (some "557/139/37/545/135/511/562"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/511/562", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/1/539/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/18/539/135/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/18/539/135/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/18/539/252/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/18/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/18/539/412/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/18/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/18/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/18/539/0"), (some "557/139/37/545/135/514/520"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/514/520", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/18/539/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/18/539/135/0"), (some "557/139/37/545/135/514/521"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/514/521", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/18/539/135/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/18/539/252/0"), (some "557/139/37/545/135/514/522"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/514/522", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/18/539/252/0", "556/139/412/548/18/539/252/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/18/539/252/252"), (some "557/139/37/545/135/514/522"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/514/522", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/18/539/252/0", "556/139/412/548/18/539/252/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/18/539/412/0"), (some "557/139/37/545/135/514/523"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/18/539/412/135"), (some "557/139/37/545/135/514/523"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/18/539/412/252"), (some "557/139/37/545/135/514/523"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/18"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/32"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/47"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/64"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/32/539/76"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/76"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/89"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/102"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/102"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/113"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/124"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/136"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/153"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/164"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/175"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/32/539/186"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
