import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/131"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/135"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/139"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/142"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/143"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/144"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/145"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/147"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/148"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/150"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/152"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/155"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/158"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/160"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/161"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/162"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/165"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/167"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/170"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/171"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/175"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/176"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/177"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/178"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/179"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/181"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/183"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/184"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/185"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/186"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/188"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/190"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/192"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/196"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/198"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/199"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/201"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/202"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/205"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/206"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/208"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/209"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/210"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/211"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/213"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/215"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/217"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/218"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/222"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/226"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/227"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/228"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/229"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/230"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/231"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/232"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/235"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/241"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/242"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/245/0"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/245/108"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/246/0"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/246/108"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/246/134"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/246/154"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/248"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/249"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/252"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/2"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/4"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/8"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/0"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/108"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/134"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/154"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/174"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/187"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/225"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/1"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/19"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/35"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/53"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/66"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/78"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/88"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/97"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/119"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/168"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/220"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/233"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/236"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/238"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/240"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/245/134"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/245/154"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/245/174"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
