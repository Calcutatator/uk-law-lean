import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/222/376/294"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/310"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/329"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/1"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/15"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/28"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/40"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/52"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/69"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/82"), (some "377/148/34/347/143"), (some ⟨2013, 5, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/148/34/347/143", ⟨2013, 5, 28, by decide +kernel⟩, ⟨["348/148/222/371/0", "348/148/222/376/0", "348/148/222/376/143", "348/148/222/376/222", "348/148/222/376/249", "348/148/222/376/265", "348/148/222/376/279", "348/148/222/376/294", "348/148/222/376/310", "348/148/222/376/329", "348/148/222/376/1", "348/148/222/376/15", "348/148/222/376/28", "348/148/222/376/40", "348/148/222/376/52", "348/148/222/376/69", "348/148/222/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/222/376/98"), (some "377/148/209/347/143"), (some ⟨2013, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/222/376/112/0"), (some "377/148/209/347/143"), (some ⟨2013, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/222/376/129"), (some "377/148/209/347/143"), (some ⟨2013, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/222/376/144"), (some "377/148/209/347/143"), (some ⟨2013, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/222/376/176"), (some "377/148/209/347/143"), (some ⟨2013, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/222/376/190"), (some "377/148/209/347/143"), (some ⟨2013, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/236"), (some "377/151/235/347/143"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"377/151/235/347/143", ⟨2017, 1, 1, by decide +kernel⟩, ⟨["348/148/265/376/236"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/233"), (some "377/151/52/347/143"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"377/151/52/347/143", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["348/148/265/376/233"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/0"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/143"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/222"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/249"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/265"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/279"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/265/376/294"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/310"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/329"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/1/143"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/1/222"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/40"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/69/0/350"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/98"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/144"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/164"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/176"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/190"), (some "377/148/240/347/143/345"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/345", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/190", "348/148/265/376/194", "348/148/265/376/200", "348/148/265/376/207", "348/148/265/376/211", "348/148/265/376/214"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/265/376/194"), (some "377/148/240/347/143/345"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/345", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/190", "348/148/265/376/194", "348/148/265/376/200", "348/148/265/376/207", "348/148/265/376/211", "348/148/265/376/214"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/200"), (some "377/148/240/347/143/345"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/345", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/190", "348/148/265/376/194", "348/148/265/376/200", "348/148/265/376/207", "348/148/265/376/211", "348/148/265/376/214"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/207"), (some "377/148/240/347/143/345"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/345", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/190", "348/148/265/376/194", "348/148/265/376/200", "348/148/265/376/207", "348/148/265/376/211", "348/148/265/376/214"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/211"), (some "377/148/240/347/143/345"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/345", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/190", "348/148/265/376/194", "348/148/265/376/200", "348/148/265/376/207", "348/148/265/376/211", "348/148/265/376/214"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/214"), (some "377/148/240/347/143/345"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"377/148/240/347/143/345", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/190", "348/148/265/376/194", "348/148/265/376/200", "348/148/265/376/207", "348/148/265/376/211", "348/148/265/376/214"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/214"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/218"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/223"), (some "377/148/240/347/143/349"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"377/148/240/347/143/349", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/223", "348/148/265/376/229"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/223"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/229"), (some "377/148/240/347/143/349"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/349", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/223", "348/148/265/376/229"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/233"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/236"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/265/376/239"), (some "377/148/240/347/143/350"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"377/148/240/347/143/350", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/239", "348/148/265/376/241", "348/148/265/376/242", "348/148/265/376/243"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/239"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/241"), (some "377/148/240/347/143/350"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/350", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/239", "348/148/265/376/241", "348/148/265/376/242", "348/148/265/376/243"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/242"), (some "377/148/240/347/143/350"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/240/347/143/350", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/239", "348/148/265/376/241", "348/148/265/376/242", "348/148/265/376/243"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/243"), (some "377/148/240/347/143/350"), (some ⟨2013, 12, 21, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"377/148/240/347/143/350", ⟨2013, 12, 21, by decide +kernel⟩, ⟨["348/148/265/376/239", "348/148/265/376/241", "348/148/265/376/242", "348/148/265/376/243"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/265/376/243"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/245"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/247"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/250"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/251"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/254"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/256"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/265/376/258"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/259"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/260"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/261"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/262"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/263"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/266"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/267"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/376/270"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/0"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/143"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/222"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/265/375/0/370/249"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/265"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/279"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/294"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/310"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/329"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/1"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/15"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/28"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/40"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/52"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/69"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/265/375/0/370/82"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/98"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/112"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/0/370/129"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/143"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/249/370/0"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/265/375/249/370/143"), none, (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/279/376/0"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/143"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/222"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/249"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/265"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
