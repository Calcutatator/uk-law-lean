import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/279/376/279"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/294"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/310"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/329"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/1"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/15"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/28"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/40"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/52"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/69"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/82"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/98"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/279/376/112"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/129"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/144"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/164"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/176"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/190"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/194"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/200"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/207"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/211"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/214"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/218"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/279/376/223"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/229"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/233"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/236"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/279/376/243"), (some "377/149/271/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"377/149/271/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["348/148/279"], []⟩, (some [.scotland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "348/148/294/376/0"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/143"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/222"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/265"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/279"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/294"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/310"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/294/376/329"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/1"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/15"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/28"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/40"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/52"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/69"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/82"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/98"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/112"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/129"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/144"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/294/376/164"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/190"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/194"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/200"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/207"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/211"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/214"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/218"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/223"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/229"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/233"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/236"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/294/376/239"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/241"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/242"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/243"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/245"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/247"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/250"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/251"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/254"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/256"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/258"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/259"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/294/376/260"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/261"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/262"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/263"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/266"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/267"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/269"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/271"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/272"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/273"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/276"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/277"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/294/376/278"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/280"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/376/281"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/0"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/143"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/222"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/249"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/265"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/279"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/294"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/310"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "348/148/294/375/0/370/329"), (some "377/148/199/347/143"), (some ⟨2013, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"377/148/199/347/143", ⟨2013, 9, 16, by decide +kernel⟩, ⟨["348/148/294"], []⟩, (some [.scotland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
