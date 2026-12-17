import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/265/370/329/222"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/329/249"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/329/143"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/329/222"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/329/249"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/1"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/1"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/15"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/15"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/28"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/28"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/40"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/265/370/40"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/52"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/52"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/69"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/69"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/82"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/82"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/98"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/98"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/112"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/112"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/129"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/265/370/129"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/144"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/144"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/164"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/164"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/176"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/176"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/190"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/190"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/194"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/194"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/200"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/265/370/200"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/207"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/207"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/211"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/211"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/214"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/214"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/218"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/218"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/223"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/223"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/249/249"), (some "383/148/175/347/143/351"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/351", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/375/265/370/249/249", "382/148/279/375/265/370/329/0", "382/148/279/375/265/370/329/265", "382/148/279/375/265/370/329/279", "382/148/279/375/265/370/329/294"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "383/148/175/347/143/351"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/351", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/375/265/370/249/249", "382/148/279/375/265/370/329/0", "382/148/279/375/265/370/329/265", "382/148/279/375/265/370/329/279", "382/148/279/375/265/370/329/294"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "382/148/294/376/69"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/82"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/0/370/0"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/0/370/143"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/0/370/222"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/0/370/249"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/0/370/265"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/143/370/0"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/143/370/143"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/143/370/222"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/143/370/249"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/294/375/143/370/265"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/143/370/279"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/375/143/370/294"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/0"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/143"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/222"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/249"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/265"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/279"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/294"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/310"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/329"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/294/376/1"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/15"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/15"), (some "383/149/105/347/143"), (some ⟨2014, 1, 30, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/105/347/143", ⟨2014, 1, 30, by decide +kernel⟩, ⟨["382/148/294/376/15", "382/148/294/376/40"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/28"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/40"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/40"), (some "383/149/105/347/143"), (some ⟨2014, 1, 30, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/105/347/143", ⟨2014, 1, 30, by decide +kernel⟩, ⟨["382/148/294/376/15", "382/148/294/376/40"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/294/376/52"), (some "383/149/309/347/143"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/309/347/143", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/294"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/310/376/143"), (some "383/148/97/347/143"), (some ⟨2013, 7, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/97/347/143", ⟨2013, 7, 15, by decide +kernel⟩, ⟨["382/148/310/376/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 7, 15, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/0/0"), (some "383/148/139/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/222/345", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/0/0", "382/148/1/376/0/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/0/143"), (some "383/148/139/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/222/345", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/0/0", "382/148/1/376/0/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/0/222"), (some "383/148/139/347/249/345"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/249/345", ⟨2013, 12, 1, by decide +kernel⟩, ⟨["382/148/1/376/0/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/143"), (some "383/148/139/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/222/349", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/1/376/222"), (some "383/148/139/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/222/350", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/249"), (some "383/148/139/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/222/351", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/265"), (some "383/148/139/347/143/345"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/1/376/265"), (some "383/148/139/347/222/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/1/376/279"), (some "383/148/139/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/222/353", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/279"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/294"), (some "383/148/139/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/148/139/347/222/354", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/294"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "383/148/139/347/222/355"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/222/355", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/310/0", "382/148/1/376/310/143", "382/148/1/376/310/222", "382/148/1/376/310/249", "382/148/1/376/310/265", "382/148/1/376/310/279", "382/148/1/376/310/294", "382/148/1/376/310/310", "382/148/1/376/310/15"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "382/148/1/376/310/329"), (some "383/148/139/347/249/349"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/249/349", ⟨2013, 12, 1, by decide +kernel⟩, ⟨["382/148/1/376/310/329", "382/148/1/376/310/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/310/1"), (some "383/148/139/347/249/349"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/249/349", ⟨2013, 12, 1, by decide +kernel⟩, ⟨["382/148/1/376/310/329", "382/148/1/376/310/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/329"), (some "383/148/139/347/249/350"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/139/347/249/350", ⟨2013, 12, 1, by decide +kernel⟩, ⟨["382/148/1/376/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/1/376/1/0"), (some "383/148/139/347/222/356"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/148/139/347/222/356", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/1/0", "382/148/1/376/1/143", "382/148/1/376/1/222", "382/148/1/376/1/249"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/1/376/1/143"), (some "383/148/139/347/222/356"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/148/139/347/222/356", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/1/376/1/0", "382/148/1/376/1/143", "382/148/1/376/1/222", "382/148/1/376/1/249"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
