import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/254/0"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/254/112"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/254/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/254/172"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/0"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/112"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/172"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/197"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/212"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/223"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/240"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/257/256"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/1"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/15"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/26"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/38"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/52"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/259"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/261"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/262"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/263/172"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/263/197"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/263/212"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/264"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/266"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/269"), (some "306/115/165/275/147/278"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/0"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/0"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/112"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/147"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/163"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/0"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/172"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/223"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/166/240"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/112"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/147"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/197"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/212"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/168"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/171"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/173"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/176"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/180/0"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/180/112"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/180/172"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/180/256"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "276/114/212/305/183"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/185"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/187"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/191"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/192"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/193"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/195"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/198"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/199"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/201"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/202"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/204"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/206"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/207"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/208"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/209"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/210"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/213"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/214"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/233"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/60/0"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/60/112"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/304/197"), none, (some ⟨2016, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/112"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/197"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/212"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/69"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/99"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/113/112"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/113/147"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 6),
  (⟨(some "276/114/212/305/131"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/139/212"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/145/147"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 17 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/150/212"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/159"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/161"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/0"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/172"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/223"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/166/240"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/173"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/180/0"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/180/112"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/180/172"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/180/256"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
