import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/461/523/43"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/54"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/65"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/77"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/95"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/106"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/117"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/129"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/146"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/157"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/168"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/179"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/461/523/190"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/201"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/212"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/223"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/234"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/246"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/257"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/268"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/279"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/290"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/301"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/523/312"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/461/523/345"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/0"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/128"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/245"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/356"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/417"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/434"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/445"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/461"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/473"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/1"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/14"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/461/522/0/516/27"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/43"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/0/516/54"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/128/516/0"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/128/516/128"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/128/516/245"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/128/516/356"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/461/522/128/516/417"), (some "524/133/191/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/14/523/0"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/128"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/245"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/356"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/14/523/417"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/434"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/445"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/461"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/473"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/1"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/14"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/27"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/43"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/54"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/65"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/77"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/14/523/95"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/106"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/117"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/129"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/146"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/157"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/168"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/179"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/523/223"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/0"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/128"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/245"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/14/522/0/516/356"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/417"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/434"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/445"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/461"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/473"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/1"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/14"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/27"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/0/516/43"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/0"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/128"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/14/522/128/516/245"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/356"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/417"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/434"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/445"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/461"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/14/522/128/516/473"), (some "524/134/413/520/128"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/413/520/128", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["490/133/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/27/523/417"), none, (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/27/523/1"), none, (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/27/523/27"), none, (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/27/523/129"), none, (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/27/523/146"), none, (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
