import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/185"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/195"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/198"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/201"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/235"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/236/112"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/236/147"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/238/112"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/238/147"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/238/172"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/243"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/1"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/249/147"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/249/172"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/249/1"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/251/147"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/251/172"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/251/256"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/254/112"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/254/147"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/254/172"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/26"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/38"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/257/52"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/263/172"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/263/197"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/263/212"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/266"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/268"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/8"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/10"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/11"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/49"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/60/0"), none, (some ⟨2015, 11, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/53"), (some "306/114/160/275/112"), (some ⟨2015, 10, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/114/160/275/112", ⟨2015, 10, 31, by decide +kernel⟩, ⟨["276/114/212/305/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "276/114/240/305/0"), (some "306/114/175/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/240/305/112"), (some "306/114/175/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/204"), (some "306/116/132/275/112/0/273"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/204"), (some "306/116/132/275/112/112/273"), (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"306/116/132/275/112/112/273", ⟨2017, 9, 30, by decide +kernel⟩, ⟨["276/114/256/305/204", "276/114/256/305/206", "276/114/256/305/207"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "276/114/256/305/206"), none, (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/206"), (some "306/116/132/275/112/112/273"), (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"306/116/132/275/112/112/273", ⟨2017, 9, 30, by decide +kernel⟩, ⟨["276/114/256/305/204", "276/114/256/305/206", "276/114/256/305/207"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "276/114/256/305/207"), (some "306/116/132/275/112/0/278"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/207"), (some "306/116/132/275/112/112/273"), (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"306/116/132/275/112/112/273", ⟨2017, 9, 30, by decide +kernel⟩, ⟨["276/114/256/305/204", "276/114/256/305/206", "276/114/256/305/207"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "276/114/256/305/208"), (some "306/116/132/275/112/0/279"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/116/132/275/112/0/279", ⟨2017, 9, 15, by decide +kernel⟩, ⟨["276/114/256/305/208"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 15, by decide +kernel⟩], 1),
  (⟨(some "276/114/256/305/209"), (some "306/116/132/275/112/0/280"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"306/116/132/275/112/0/280", ⟨2017, 9, 15, by decide +kernel⟩, ⟨["276/114/256/305/209"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "276/114/256/305/210"), (some "306/116/132/275/112/112/277"), (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/116/132/275/112/112/277", ⟨2017, 9, 30, by decide +kernel⟩, ⟨["276/114/256/305/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "276/114/256/305/213"), (some "306/116/132/275/112/112/278"), (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/116/132/275/112/112/278", ⟨2017, 9, 30, by decide +kernel⟩, ⟨["276/114/256/305/213"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "276/114/256/305/112"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/256/305/147"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/172"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/197"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/212"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/223"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/240"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/256"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/1"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/15"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/26"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/38"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/105"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/256/305/113"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/129"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/130"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/131/0"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/131/112"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/131/147"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/134"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/138"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/139"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/140"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/143"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/145"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/256/305/148"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/150"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/152"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/157"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/159"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/161"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/163"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/168"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/171"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/173"), none, (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/176"), none, (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/180"), none, (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/256/305/183"), none, (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/185"), none, (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/187"), none, (some ⟨2017, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/191"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/192"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/193"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/195"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/198"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/199"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/201"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/202"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/131/0"), none, (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
