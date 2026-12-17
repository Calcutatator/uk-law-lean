import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/104"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/105"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/106"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/107"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/108"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/109"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/110"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/111"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/112"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/114"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/115"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/116"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/117"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/118"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/120"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/121"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/122"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/124"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/125"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/127"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/128"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/129"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/130"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/131"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/132"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/133"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/135"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/136"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/137"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/139"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/140"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/141"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/142"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/143"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/144"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/146"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/147"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/148"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/149"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/152"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/153"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/158"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/166"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/167"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/168"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/169"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/170"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/171"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/172"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/174"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/175"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/176"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/177"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/178"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/179"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/180"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/181"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/182"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/183"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/185"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/186"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/187"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/188"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/189"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/192"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/197"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/198"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/199"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/200"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/201"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/202"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/0/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/0/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/0/449/256"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/0/449/293"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/0/449/312"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/150/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/150/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/150/449/256"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/150/449/293"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/150/449/312"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/256"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/256/449/293"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/312"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/332"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/353"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/372"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/396"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/1"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/21"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/42"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/62"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/256/449/80"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/293/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
