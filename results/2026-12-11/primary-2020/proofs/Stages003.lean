import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/245/523/1"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/14"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/27"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/43"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/54"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/65"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/77"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/95"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/106"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/117"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/129"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/146"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/245/523/157"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/168"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/179"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/190"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/201"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/212"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/223"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/234"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/246"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/257"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/268"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/279"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/245/522/516/0"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/522/516/128"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/522/516/245"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/522/516/356"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/522/516/417"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/356/523/128/491"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/245"), (some "524/133/276/520/128/128/485"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/245"), (some "524/133/276/520/128/128/491"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/356"), (some "524/133/276/522"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/417"), (some "524/133/276/522"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/434"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/445"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/356/523/461"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/473"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/1"), (some "524/133/276/520/128/245/491"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/14"), (some "524/133/276/522"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/27"), (some "524/133/276/522"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/43"), (some "524/133/11/520/128"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/133/11/520/128", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["490/133/356/523/43"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/356/523/54"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/65"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/77"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/95"), (some "524/133/276/522"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/106"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/117"), (some "524/135/168/520/128"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/135/168/520/128", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["490/133/356/523/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/356/523/129"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/146"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/157"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/168"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/179"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/190"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/201/417"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/212"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/223"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "490/133/356/523/246/461"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/246/473"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/356/523/246/1"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/246/14"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/268"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/279"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/0"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/128"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/245"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/356"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/417"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/434"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/445"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/290/461"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/356/523/301"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/312"), (some "524/133/276/522"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/323"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/334"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/345"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/357"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/368"), (some "524/133/276/522"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/356/523/1"), (some "524/133/276/520/128/245/485"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/434/523/0"), (some "524/133/80/520/128"), (some ⟨2020, 8, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/80/520/128", ⟨2020, 8, 3, by decide +kernel⟩, ⟨["490/133/434/517/0", "490/133/434/523/0", "490/133/434/523/128", "490/133/434/523/245", "490/133/434/517/128", "490/133/434/523/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 8, 3, by decide +kernel⟩], 1),
  (⟨(some "490/133/434/523/128"), (some "524/133/80/520/128"), (some ⟨2020, 8, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/80/520/128", ⟨2020, 8, 3, by decide +kernel⟩, ⟨["490/133/434/517/0", "490/133/434/523/0", "490/133/434/523/128", "490/133/434/523/245", "490/133/434/517/128", "490/133/434/523/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 8, 3, by decide +kernel⟩], 1),
  (⟨(some "490/133/434/523/245"), (some "524/133/80/520/128"), (some ⟨2020, 8, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/80/520/128", ⟨2020, 8, 3, by decide +kernel⟩, ⟨["490/133/434/517/0", "490/133/434/523/0", "490/133/434/523/128", "490/133/434/523/245", "490/133/434/517/128", "490/133/434/523/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 8, 3, by decide +kernel⟩], 1),
  (⟨(some "490/133/434/523/356"), (some "524/133/80/520/128"), (some ⟨2020, 8, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/80/520/128", ⟨2020, 8, 3, by decide +kernel⟩, ⟨["490/133/434/517/0", "490/133/434/523/0", "490/133/434/523/128", "490/133/434/523/245", "490/133/434/517/128", "490/133/434/523/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 8, 3, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/461/523/0"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/128"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/245"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/356"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/417"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/434"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/445"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/461"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/473"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/1"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/14"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/27"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
