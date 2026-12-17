import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/421/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/421/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/422/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/422/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/422/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/422/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/422/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/422/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/425"), (some "557/139/37/545/135/563"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/563", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/425"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/427"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/427"), (some "557/139/37/545/135/566"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/428"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/429"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/429"), (some "557/139/37/545/135/577"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/432"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/433"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/434"), (some "557/139/37/545/135/598"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/598", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/434"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/435/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/435/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/435/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/435/0"), (some "557/139/37/545/135/601"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/435/252"), (some "557/139/37/545/135/601"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/435/364"), (some "557/139/37/545/135/601"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/435/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/435/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/437/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/437/135"), (some "557/139/37/545/135/496"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/496", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/437/135", "556/139/412/549/437/252", "556/139/412/549/437/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/437/252"), (some "557/139/37/545/135/496"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/496", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/437/135", "556/139/412/549/437/252", "556/139/412/549/437/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/437/364"), (some "557/139/37/545/135/496"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/496", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/437/135", "556/139/412/549/437/252", "556/139/412/549/437/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/0/539/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/0/539/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/479"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/1"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/18"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/32"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/47"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/64"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/76"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/89"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/102"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/113"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/124"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/0/539/136"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/153"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/164"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/175"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/186"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/197"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/208"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/219"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/230"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/241"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/253"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/264"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/0/539/275"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/286"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/297"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/308"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/319"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/331"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/342"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/0/539/353"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/135/539/0"), (some "557/139/37/545/135/502"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/502", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/135/539/135"), (some "557/139/37/545/135/502"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/502", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/135/539/252"), (some "557/139/37/545/135/502"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/502", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/135/539/364"), (some "557/139/37/545/135/502"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/502", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/252/539/0"), (some "557/139/37/545/135/505"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/505", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/252/539/135"), (some "557/139/37/545/135/505"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/505", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/252/539/252"), (some "557/139/37/545/135/505"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/505", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/252/539/364"), (some "557/139/37/545/135/505"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/505", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/252/539/412"), (some "557/139/37/545/135/505"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/505", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/252/539/426"), (some "557/139/37/545/135/505"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/505", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/252/539/440"), (some "557/139/37/545/135/505"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/505", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/364/539/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/364/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/364/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/364/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/364/539/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/548/364/539/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/364/539/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/364/539/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/412/539/0"), (some "557/139/37/545/135/508"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/508", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/412/539/135"), (some "557/139/37/545/135/508"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/508", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/412/539/252"), (some "557/139/37/545/135/508"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/508", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/412/539/364"), (some "557/139/37/545/135/508"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/508", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/548/426/539/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/426/539/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/426/539/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/426/539/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/548/426/539/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
