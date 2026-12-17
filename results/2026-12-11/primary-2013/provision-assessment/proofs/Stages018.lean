import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/143/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/143/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/143/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/222/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/222/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/222/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/222/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/249/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/249/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/112"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/129"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/164"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/176"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/190"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/194"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/200"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/207"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/211"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/249/370/214"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/265/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/265/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/112"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/129"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/164"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/176"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/190"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/194"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/265/370/200"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/207"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/211"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/214"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/218"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/223"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/265/370/28"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/15/375/279/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/279/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/279/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/279/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/294/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/294/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
