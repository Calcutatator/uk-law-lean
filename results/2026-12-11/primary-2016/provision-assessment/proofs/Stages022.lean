import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/111"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/112"), (some "468/156/268/425/150/434"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/112"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/114"), (some "468/156/268/425/150/434"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/114"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/115"), (some "424/154/332/456/143/0/427"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/427", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/456/280", "424/154/332/456/379", "424/154/332/456/34", "424/154/332/456/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/116"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/116"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/117"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/117"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/118"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/118"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/120"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/120"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/121"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/121"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/122"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/122"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/124"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/124"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/125"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/125"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/127"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/127"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/128"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/128"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/129"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/129"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/130"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/130"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/131"), (some "468/156/268/425/150/435"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/131"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/132"), (some "468/156/268/425/150/440"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/156/268/425/150/440", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["424/154/332/450/396", "424/154/332/456/132", "424/154/332/456/133", "424/154/332/456/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/132"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/133"), (some "468/156/268/425/150/440"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/156/268/425/150/440", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["424/154/332/450/396", "424/154/332/456/132", "424/154/332/456/133", "424/154/332/456/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/133"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/135"), (some "468/156/268/425/150/440"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/156/268/425/150/440", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["424/154/332/450/396", "424/154/332/456/132", "424/154/332/456/133", "424/154/332/456/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/135"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/136"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/137"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/139"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/140"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/141"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/142"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/143"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/144"), (some "424/154/332/456/143/0/429"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/429", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/1", "424/154/332/456/136", "424/154/332/456/137", "424/154/332/456/139", "424/154/332/456/140", "424/154/332/456/141", "424/154/332/456/142", "424/154/332/456/143", "424/154/332/456/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/456/25/0"), (some "457/162/77/425/150/422"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"457/162/77/425/150/422", ⟨2023, 8, 17, by decide +kernel⟩, ⟨["426/154/0/456/25/0"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "426/154/0/456/25/150"), (some "457/162/77/425/150/427"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/162/77/425/150/427", ⟨2023, 8, 17, by decide +kernel⟩, ⟨["426/154/0/456/25/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 8, 17, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "457/162/77/425/150/429"), (some ⟨2023, 8, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/162/77/425/150/429", ⟨2023, 8, 17, by decide +kernel⟩, ⟨["426/154/0/456/29/0/422", "426/154/0/456/29/150"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "426/154/0/456/25/0"), (some "457/162/311/425/150/422"), (some ⟨2023, 3, 9, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/25/256"), (some "457/162/311/425/150/427"), (some ⟨2023, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/162/311/425/150/427", ⟨2023, 3, 9, by decide +kernel⟩, ⟨["426/154/0/456/25/256", "426/154/0/456/25/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 9, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/456/25/293"), (some "457/162/311/425/150/427"), (some ⟨2023, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/162/311/425/150/427", ⟨2023, 3, 9, by decide +kernel⟩, ⟨["426/154/0/456/25/256", "426/154/0/456/25/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 9, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/456/29/0/427"), (some "457/162/311/425/150/430"), (some ⟨2023, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/162/311/425/150/430", ⟨2023, 3, 9, by decide +kernel⟩, ⟨["426/154/0/456/29/0/427"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 9, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/455/256"), (some "457/162/311/425/150/429"), (some ⟨2023, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/162/311/425/150/429", ⟨2023, 3, 9, by decide +kernel⟩, ⟨["426/154/0/455/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 9, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/456/0"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/150"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/256"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/293"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/312"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/332"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/353"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/372"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/396"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/1"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/21"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/42"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/62"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/80"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/91"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/102"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/113"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/126"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/138"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/151"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/173"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/184"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/195"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/207"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/219"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/234"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/238"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/247"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/250"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/257"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/262"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/263"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/268"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/272"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/275"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/278"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/280"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/284"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/289"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/294"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/295"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/296"), (some "457/157/279/425/256/422"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/157/279/425/256/422", ⟨2020, 1, 10, by decide +kernel⟩, ⟨["426/154/0/456/296"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
