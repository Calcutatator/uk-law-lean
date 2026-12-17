import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/212/305/38"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/52"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/69"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/84"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/92"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/99"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/105"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/113"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/129"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/130"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/131"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/134"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/212/305/138"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/139"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/140"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/143"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/145"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/148"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/150"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/152"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/157"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/159"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/161"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/163"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/212/305/166"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/168"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/171"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/173"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/176"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/180"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/183"), (some "274/114/212/305/191/0"), (some ⟨2016, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/212/305/191/0", ⟨2016, 1, 25, by decide +kernel⟩, ⟨["274/114/212/305/138", "274/114/212/305/139", "274/114/212/305/140", "274/114/212/305/143", "274/114/212/305/166", "274/114/212/305/168", "274/114/212/305/171", "274/114/212/305/173", "274/114/212/305/176", "274/114/212/305/180", "274/114/212/305/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "274/114/212/305/185"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/187"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/191"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/192"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/0"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/0/305/112"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/147"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/172"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/197"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/212"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/223"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/240"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/256"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/1"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/15"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/26"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/38"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/0/305/52"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/69"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/84"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/92"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/99"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/105"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/113"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/129"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/130"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/131"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/134"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/138"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/0/305/139"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/140"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/143"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/145"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/148"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/150"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/152"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/157"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/159"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/161"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/163"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/166"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/0/305/168"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/171"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/173"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/176"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/180"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/183"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/185"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/187"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/191"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/192"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/193"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/195"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/0/305/198"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/199"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/201"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/202"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/204"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/206"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/207"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/208"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/209"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/305/210"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/0"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/112"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
