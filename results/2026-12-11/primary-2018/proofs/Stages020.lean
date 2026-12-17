import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/463"), (some "551/139/198/545/135/0"), (some ⟨2018, 9, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/198/545/135/0", ⟨2018, 9, 3, by decide +kernel⟩, ⟨["499/139/479/549/463", "499/139/479/549/465", "499/139/479/549/466", "499/139/479/549/467", "499/139/479/549/468"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/465"), (some "551/139/198/545/135/0"), (some ⟨2018, 9, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/198/545/135/0", ⟨2018, 9, 3, by decide +kernel⟩, ⟨["499/139/479/549/463", "499/139/479/549/465", "499/139/479/549/466", "499/139/479/549/467", "499/139/479/549/468"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/466"), (some "551/139/198/545/135/0"), (some ⟨2018, 9, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/198/545/135/0", ⟨2018, 9, 3, by decide +kernel⟩, ⟨["499/139/479/549/463", "499/139/479/549/465", "499/139/479/549/466", "499/139/479/549/467", "499/139/479/549/468"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/467"), (some "551/139/198/545/135/0"), (some ⟨2018, 9, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/198/545/135/0", ⟨2018, 9, 3, by decide +kernel⟩, ⟨["499/139/479/549/463", "499/139/479/549/465", "499/139/479/549/466", "499/139/479/549/467", "499/139/479/549/468"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/468"), (some "551/139/198/545/135/0"), (some ⟨2018, 9, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/198/545/135/0", ⟨2018, 9, 3, by decide +kernel⟩, ⟨["499/139/479/549/463", "499/139/479/549/465", "499/139/479/549/466", "499/139/479/549/467", "499/139/479/549/468"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/470"), (some "551/139/250/545/135/0/533"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/471"), (some "551/145/421/545/135/494"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/145/421/545/135/494", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["499/139/479/549/471"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/472"), (some "551/145/421/545/135/500"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/145/421/545/135/500", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["499/139/479/549/472"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/480"), (some "551/145/421/545/135/503"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/145/421/545/135/503", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["499/139/479/549/480"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/482"), (some "551/145/421/545/135/506"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/482"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/484"), (some "551/145/421/545/135/509"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/145/421/545/135/509", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["499/139/479/549/484"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/485"), (some "551/145/421/545/135/512"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/145/421/545/135/512", ⟨2024, 4, 1, by decide +kernel⟩, ⟨["499/139/479/549/485"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/548/0/539/0"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/135"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/252"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/364"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/412"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/426"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/440"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/460"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/479"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/1"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/18"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/548/0/539/32"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/47"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/64"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/76"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/89"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/102"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/113"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/124"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/136"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/0/539/153"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/135/539/0"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/135"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/548/135/539/252"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/364"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/412"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/426"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/440"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/460"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/479"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/1"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/18"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/32"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/135/539/47"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/364/539/0"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/548/364/539/135"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/252"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/364"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/412"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/426"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/440"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/460"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/479"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/1"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/364/539/18"), (some "551/142/44/545/135/135/500"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/548/412/539/0"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/135"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/548/412/539/252"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/364"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/412"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/426"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/440"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/460"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/479"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/1"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/18"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/32"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/47"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/64"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/548/412/539/76"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/89"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/102"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/113"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/124"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/412/539/136"), (some "551/142/247/545/135/503"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/503", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/548/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/0"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/135"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/252"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/364"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/412"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/426"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/548/426/539/440"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/460"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/426/539/479"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/0"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/135"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/252"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/364"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/412"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/426"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/440"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/460"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/548/460/539/479"), (some "551/140/218/545/135/503"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/503", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/548/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
