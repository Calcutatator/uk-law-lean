import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/98/370/190"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/194"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/200"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/207"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/211"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/214"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/218"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/223"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/229"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/233"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/236"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/239"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/98/370/241"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/242"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/243"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/245"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/247"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/250"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/251"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/254"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/256"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/258"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/259"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/260"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/98/370/261"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/262"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/263"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/98/370/266"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/112/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/112"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/129"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/112/370/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/112/370/164"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/329"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/1"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/15"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/28"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/129/370/40"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/52"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/69"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/82"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/98"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/112"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/129"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/164"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/176"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/190"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/194"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/375/129/370/200"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/207"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/211"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/214"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/218"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/223"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/375/129/370/222"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/15/375/144"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/376/0"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/376/143"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/376/222"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/376/249"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/15/376/265"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/376/279"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/376/294"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/15/376/310"), (some "377/150/13/347/143"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/150/13/347/143", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["348/148/15"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/28/376/310/0"), (some "377/150/316/347/143"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/150/316/347/143", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["348/148/28"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/28/376/310/143"), (some "377/150/316/347/143"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/150/316/347/143", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["348/148/28"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/28/375/370/310/279"), (some "377/150/316/347/143"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/150/316/347/143", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["348/148/28"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/28/376/310/0"), (some "377/149/58/347/143"), (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/58/347/143", ⟨2014, 8, 1, by decide +kernel⟩, ⟨["348/148/28/376/310/0", "348/148/28/376/310/143"], []⟩, (some [.scotland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/28/376/310/143"), (some "377/149/58/347/143"), (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/58/347/143", ⟨2014, 8, 1, by decide +kernel⟩, ⟨["348/148/28/376/310/0", "348/148/28/376/310/143"], []⟩, (some [.scotland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/28/376/310/0"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/310/143"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/329/143"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
