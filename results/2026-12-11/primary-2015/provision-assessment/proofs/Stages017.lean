import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/256/305/131/112"), none, (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/145"), none, (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/152"), none, (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/157"), none, (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/204"), none, (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/209"), none, (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/166"), (some "306/114/178/275/112"), (some ⟨2015, 12, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/52"), (some "306/114/164/275/112"), (some ⟨2015, 11, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/69"), (some "306/114/164/275/112"), (some ⟨2015, 11, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/84"), (some "306/114/164/275/112"), (some ⟨2015, 11, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/256/305/99"), (some "306/114/164/275/112"), (some ⟨2015, 11, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/231/0"), (some "306/118/270/275/112/0/273"), (some ⟨2019, 4, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/118/270/275/112/0/273", ⟨2019, 4, 26, by decide +kernel⟩, ⟨["276/114/1/305/231/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/305/231/112"), (some "306/118/270/275/112/112"), (some ⟨2021, 1, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/231/147"), (some "306/118/270/275/112/112"), (some ⟨2021, 1, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/231/172"), (some "306/118/270/275/112/112"), (some ⟨2021, 1, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/231/197"), (some "306/118/270/275/112/112"), (some ⟨2021, 1, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/231/212"), (some "306/118/270/275/112/112"), (some ⟨2021, 1, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/235/0"), (some "306/118/270/275/112/0/277"), (some ⟨2019, 4, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/118/270/275/112/0/277", ⟨2019, 4, 26, by decide +kernel⟩, ⟨["276/114/1/305/235"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/1/305/235/147"), (some "306/118/270/275/112/0/277"), (some ⟨2019, 4, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/118/270/275/112/0/277", ⟨2019, 4, 26, by decide +kernel⟩, ⟨["276/114/1/305/235"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/1/305/235/112"), (some "306/118/270/275/112/0/277"), (some ⟨2019, 4, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/118/270/275/112/0/277", ⟨2019, 4, 26, by decide +kernel⟩, ⟨["276/114/1/305/235"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/1/305/235/172"), (some "306/118/270/275/112/0/277"), (some ⟨2019, 4, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/118/270/275/112/0/277", ⟨2019, 4, 26, by decide +kernel⟩, ⟨["276/114/1/305/235"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/1/305/210"), (some "306/117/5/275/147"), (some ⟨2018, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/207"), (some "306/116/181/275/112/273"), (some ⟨2017, 12, 20, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/251"), (some "306/116/181/275/112/277"), (some ⟨2017, 12, 20, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/304/112/298/197"), (some "306/116/181/275/112/278"), (some ⟨2017, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/112/0"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/112/112"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/112/147"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/147"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/147"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/172"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/172"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/197"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/197"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/212/0"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/212/112"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/305/212/147"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/212/0"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/212/112"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/212/147"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/212/172"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/212/197"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/223"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/223"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/240/0"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/240/0"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/240/112"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/240/147"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/305/256/0"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/256/112"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/256/0"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/256/112"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/256/147"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/256/172"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/1"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/1"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨none, (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "276/114/1/305/15/197"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/15/212"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/305/26"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/26"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/38"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/38"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/52"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/52"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/69/0"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/69/112"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/69/147"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/69/0"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/69/112"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/69/147"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/305/69/172"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/69/197"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/84/212"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/84/223"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/0"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/112"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/212"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/223"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/0"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/112"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/212"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/223"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/305/92/147"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/172"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/92/197"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/99"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/105"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/113"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/129"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/130"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/131"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/134"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/138"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/139"), (some "306/115/39/275/147/273"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
