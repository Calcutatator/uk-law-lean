import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/131"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/134"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/138"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/139"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/140"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/143"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/145"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/148"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/150"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/152"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/157"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/159"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/161"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/163"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/166"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/168"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/171"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/173"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/176"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/180"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/183"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/185"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/187"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/191"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/192"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/0"), (some "311/114/86/275/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/112"), (some "311/114/86/275/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/147"), (some "311/114/86/275/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/172"), (some "311/114/86/275/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/0"), (some "311/114/86/275/172/273"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/112"), (some "311/114/86/275/172/273"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/147"), (some "311/114/86/275/172/273"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/193/172"), (some "311/114/86/275/172/273"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/195"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/195"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/198"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/198"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/199"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/199"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/201"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/201"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/202"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/202"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/204"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/204"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/206"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/206"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/207"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/207"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/208"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/208"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/209"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/209"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/210"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/210"), (some "311/114/86/275/172/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/213"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/214"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/215"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/216"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/217"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/218"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/219"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/220"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/221"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/222"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/224"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/225"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/228"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/229"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/231"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/233"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/235"), (some "311/114/86/275/147/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/236"), (some "311/114/86/275/147/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/236"), (some "311/114/45/275/112/273"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/236"), (some "311/114/267/275/112/277"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/238"), (some "311/114/86/275/147/280"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/239"), (some "311/114/86/275/147/280"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/241"), (some "311/114/86/275/147/280"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/243"), (some "311/114/86/275/147/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/243"), (some "311/114/82/275/147"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/82/275/147", ⟨2015, 8, 3, by decide +kernel⟩, ⟨["310/114/69/305/243"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/69/305/245"), (some "311/114/45/275/112/277"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/45/275/112/277", ⟨2015, 5, 27, by decide +kernel⟩, ⟨["310/114/69/305/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 27, by decide +kernel⟩], 1),
  (⟨(some "310/114/69/305/247"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/247"), (some "311/114/267/275/112/273"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/248"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/248"), (some "311/114/267/275/112/273"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/249"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/249"), (some "311/114/267/275/112/273"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/250"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/250"), (some "311/114/267/275/112/273"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/251"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/251"), (some "311/114/267/275/112/273"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/252/0"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/252/112"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/252/147"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/252/172"), (some "316/114/107/275/112"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/252/0"), (some "311/114/267/275/112/273"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
