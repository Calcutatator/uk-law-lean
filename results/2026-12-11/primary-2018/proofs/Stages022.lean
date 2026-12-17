import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/32/548/539/253"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/264"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/275"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/286"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/297"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/308"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/319"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/331"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/342"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/353"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/365"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/376"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/32/548/539/387"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/398"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/404"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/405"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/406"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/408"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/410"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/411"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/413"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/415"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/416"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/417"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/32/548/539/418"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/419"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/420"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/421"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/422"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/425"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/427"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/428"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/429"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/432"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/433"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/434"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/32/548/539/435"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/437"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/438"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/439"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/441"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/548/539/442"), (some "551/140/54/545/135"), (some ⟨2019, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/32/549/252"), (some "551/139/233/545/135"), (some ⟨2018, 10, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/233/545/135", ⟨2018, 10, 4, by decide +kernel⟩, ⟨["499/139/32/549/252", "499/139/32/549/364", "499/139/32/549/412", "499/139/32/549/426", "499/139/32/549/76", "499/139/32/549/89", "499/139/32/549/102", "499/139/32/549/113", "499/139/32/549/124", "499/139/32/549/136", "499/139/32/549/153", "499/139/32/549/219", "499/139/32/549/230", "499/139/32/549/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 4, by decide +kernel⟩], 1),
  (⟨(some "499/139/32/549/364"), (some "551/139/233/545/135"), (some ⟨2018, 10, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/233/545/135", ⟨2018, 10, 4, by decide +kernel⟩, ⟨["499/139/32/549/252", "499/139/32/549/364", "499/139/32/549/412", "499/139/32/549/426", "499/139/32/549/76", "499/139/32/549/89", "499/139/32/549/102", "499/139/32/549/113", "499/139/32/549/124", "499/139/32/549/136", "499/139/32/549/153", "499/139/32/549/219", "499/139/32/549/230", "499/139/32/549/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 4, by decide +kernel⟩], 1),
  (⟨(some "499/139/32/549/412"), (some "551/139/233/545/135"), (some ⟨2018, 10, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/233/545/135", ⟨2018, 10, 4, by decide +kernel⟩, ⟨["499/139/32/549/252", "499/139/32/549/364", "499/139/32/549/412", "499/139/32/549/426", "499/139/32/549/76", "499/139/32/549/89", "499/139/32/549/102", "499/139/32/549/113", "499/139/32/549/124", "499/139/32/549/136", "499/139/32/549/153", "499/139/32/549/219", "499/139/32/549/230", "499/139/32/549/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 4, by decide +kernel⟩], 1),
  (⟨(some "499/139/32/549/426"), (some "551/139/233/545/135"), (some ⟨2018, 10, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/233/545/135", ⟨2018, 10, 4, by decide +kernel⟩, ⟨["499/139/32/549/252", "499/139/32/549/364", "499/139/32/549/412", "499/139/32/549/426", "499/139/32/549/76", "499/139/32/549/89", "499/139/32/549/102", "499/139/32/549/113", "499/139/32/549/124", "499/139/32/549/136", "499/139/32/549/153", "499/139/32/549/219", "499/139/32/549/230", "499/139/32/549/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 4, by decide +kernel⟩], 1),
  (⟨(some "499/139/47/549/0"), (some "551/139/201/545/135/135"), (some ⟨2019, 3, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/201/545/135/135", ⟨2019, 3, 8, by decide +kernel⟩, ⟨["499/139/47/549/0", "499/139/47/549/135", "499/139/47/549/252", "499/139/47/549/364", "499/139/47/549/412", "499/139/47/549/426", "499/139/47/549/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/47/549/135"), (some "551/139/201/545/135/135"), (some ⟨2019, 3, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/201/545/135/135", ⟨2019, 3, 8, by decide +kernel⟩, ⟨["499/139/47/549/0", "499/139/47/549/135", "499/139/47/549/252", "499/139/47/549/364", "499/139/47/549/412", "499/139/47/549/426", "499/139/47/549/440"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/47/549/252"), (some "551/139/201/545/135/135"), (some ⟨2019, 3, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/201/545/135/135", ⟨2019, 3, 8, by decide +kernel⟩, ⟨["499/139/47/549/0", "499/139/47/549/135", "499/139/47/549/252", "499/139/47/549/364", "499/139/47/549/412", "499/139/47/549/426", "499/139/47/549/440"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/47/549/364"), (some "551/139/201/545/135/135"), (some ⟨2019, 3, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/201/545/135/135", ⟨2019, 3, 8, by decide +kernel⟩, ⟨["499/139/47/549/0", "499/139/47/549/135", "499/139/47/549/252", "499/139/47/549/364", "499/139/47/549/412", "499/139/47/549/426", "499/139/47/549/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/47/549/412"), (some "551/139/201/545/135/135"), (some ⟨2019, 3, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/201/545/135/135", ⟨2019, 3, 8, by decide +kernel⟩, ⟨["499/139/47/549/0", "499/139/47/549/135", "499/139/47/549/252", "499/139/47/549/364", "499/139/47/549/412", "499/139/47/549/426", "499/139/47/549/440"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/47/549/426"), (some "551/139/201/545/135/135"), (some ⟨2019, 3, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/139/201/545/135/135", ⟨2019, 3, 8, by decide +kernel⟩, ⟨["499/139/47/549/0", "499/139/47/549/135", "499/139/47/549/252", "499/139/47/549/364", "499/139/47/549/412", "499/139/47/549/426", "499/139/47/549/440"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/47/549/440"), (some "551/139/201/545/135/135"), (some ⟨2019, 3, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/201/545/135/135", ⟨2019, 3, 8, by decide +kernel⟩, ⟨["499/139/47/549/0", "499/139/47/549/135", "499/139/47/549/252", "499/139/47/549/364", "499/139/47/549/412", "499/139/47/549/426", "499/139/47/549/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/47/549/460"), (some "551/139/201/545/135/0"), (some ⟨2018, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/47/549/479"), (some "551/139/201/545/135/0"), (some ⟨2018, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/47/549/1"), (some "551/139/201/545/135/0"), (some ⟨2018, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/64/549/0"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/135"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/252"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/364"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/64/549/412"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/426"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/440"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/460"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/479"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/1"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/18"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/32"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/47"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/64/549/64"), (some "551/140/148/545/135"), (some ⟨2019, 10, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/148/545/135", ⟨2019, 10, 15, by decide +kernel⟩, ⟨["499/139/64"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "499/139/76/549/0"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/135"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/76/549/252"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/364"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/412"), (some "551/144/456/545/135/135"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/144/456/545/135/135", ⟨2022, 6, 1, by decide +kernel⟩, ⟨["499/139/76/549/412", "499/139/76/549/47"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/76/549/426"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/440"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/460"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/479"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/1"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/18"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/32"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/76/549/47"), (some "551/144/456/545/135/135"), (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/144/456/545/135/135", ⟨2022, 6, 1, by decide +kernel⟩, ⟨["499/139/76/549/412", "499/139/76/549/47"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/76/549/64"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/76/549/89"), (some "551/144/456/545/135/0"), (some ⟨2025, 2, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/0/549/0"), (some "557/139/444/498/135"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "557/139/444/498/135"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .targetUnresolved, [], 9),
  (⟨(some "555/139/135/549/0"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/0"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/135"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/252"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/364"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/412"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/426"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/440"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/135/548/539/460"), (some "557/139/443/498/135"), (some ⟨2018, 6, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 20 := by decide +kernel
