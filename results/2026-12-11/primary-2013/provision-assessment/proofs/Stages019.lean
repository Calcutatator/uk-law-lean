import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/294/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/112"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/129"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/164"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/176"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/190"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/194"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/200"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/294/370/207"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/310/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/112"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/129"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/164"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/176"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/190"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/310/370/194"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/200"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/310/370/207"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/329/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/329/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/329/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/329/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/1/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/1/370/112"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/129"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/164"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/176"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/190"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/194"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/200"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/207"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/211"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/214"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/218"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/1/370/223"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/229"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/233"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/236"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/239"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/241"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/242"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/243"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/245"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/247"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/250"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/251"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/1/370/254"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/256"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/258"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/259"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/260"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/261"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/262"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/1/370/263"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/15/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/15/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/15/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/15/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
