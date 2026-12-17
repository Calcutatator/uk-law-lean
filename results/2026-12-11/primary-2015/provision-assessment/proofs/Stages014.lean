import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/44/197"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/44/212"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/46/172"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/46/197"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/46/212"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/147"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/172"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/197"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/231"), (some "306/116/108/275/112"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/113/0"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/113/172"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/113/112"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/113/147"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨none, none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .targetUnresolved, [], 2),
  (⟨(some "276/114/212/305/130"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/138"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/139/212"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/140"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/143"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/145/0"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/145/112"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/145/147"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/150/0"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/150/112"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/150/147"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/150/172"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/150/197"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/150/212"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/152"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/157"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/159"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/112"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/60/0"), (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/305/60/112"), (some "306/115/177/275/112/277"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/115/177/275/112/277", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/305/60/112", "276/114/212/304/197"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .targetUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/304/172/298/212"), (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/304/172/298/223"), (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/304/172/298/256"), (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/304/172/298/1"), (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/304/172/298/15"), (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/304/172/298/26"), (some "306/115/177/275/112/273"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/115/177/275/112/273", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/304/172/298/197/277", "276/114/212/304/172/298/197/278", "276/114/212/304/172/298/212", "276/114/212/304/172/298/223", "276/114/212/304/172/298/256", "276/114/212/304/172/298/1", "276/114/212/304/172/298/15", "276/114/212/304/172/298/26", "276/114/212/305/60/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/304/197"), (some "306/115/177/275/112/277"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/115/177/275/112/277", ⟨2016, 12, 20, by decide +kernel⟩, ⟨["276/114/212/305/60/112", "276/114/212/304/197"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/212/305/215"), none, (some ⟨2016, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/216"), none, (some ⟨2016, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/217"), none, (some ⟨2016, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/219"), none, (some ⟨2016, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/224"), none, (some ⟨2016, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/172"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/197"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/212"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/223"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/240"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/0"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/147"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/172"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/223"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/112"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/197"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/256/212"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/1"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/15"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/26"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/38"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/52"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/69"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/84"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/92"), (some "306/115/165/275/112"), (some ⟨2016, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/105"), (some "306/115/165/275/147/273"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/236/0"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/236/112"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/236/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 8),
  (⟨(some "276/114/212/305/238/112"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/238/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/238/172"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/239"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/241"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/0"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/112"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/172"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/197"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/212"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 19 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/247/223"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/240"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/256"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/247/1"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/248"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/249/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/249/172"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/249/1"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/251/147"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/251/172"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/251/256"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/252"), (some "306/115/165/275/147/277"), (some ⟨2017, 1, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
