import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/0/376/222"), (some "383/148/291/347/249/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/291/347/249/350", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/0/376/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/0/376/249"), (some "383/148/197/347/143"), (some ⟨2014, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"383/148/197/347/143", ⟨2014, 1, 1, by decide +kernel⟩, ⟨["382/148/0/376/249"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/0/376/249"), (some "383/148/291/347/222"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/222/376/265"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/265"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/279"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/279"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/294"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/294"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/310"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/310"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/329"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/222/376/329"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/1"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/1"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/15"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/15"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/0"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/143"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/222"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/249"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/265"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/279"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/294"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/222/375/370/310"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/329"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/1"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/15"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/28"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/40"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/52"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/69"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/82"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/98"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/112"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/129"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/222/375/370/144"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/164"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/176"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/190"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/194"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/200"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/207"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/211"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/214"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/218"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/223"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/229"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/222/375/370/0"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/143"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/222"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/249"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/265"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/279"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/294"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/310"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/329"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/1"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/15"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/28"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/222/375/370/40"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/52"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/69"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/82"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/98"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/112"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/129"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/144"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/164"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/176"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/190"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/194"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/222/375/370/200"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/207"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/211"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/214"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/218"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/223"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/375/370/229"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/0"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/0"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/143"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/143"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/222"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/222/376/222"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/249"), (some "389/148/216/347/143"), (some ⟨2013, 11, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"389/148/216/347/143", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/222/376/249"), (some "383/148/210/347/143"), (some ⟨2013, 10, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/210/347/143", ⟨2013, 10, 15, by decide +kernel⟩, ⟨["382/148/222"], ["382/148/222/376/28"]⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/249/376/0"), (some "383/148/179/347/143"), (some ⟨2013, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"383/148/179/347/143", ⟨2013, 10, 8, by decide +kernel⟩, ⟨["382/148/249"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2013, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/249/376/143"), (some "383/148/179/347/143"), (some ⟨2013, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"383/148/179/347/143", ⟨2013, 10, 8, by decide +kernel⟩, ⟨["382/148/249"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2013, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/249/376/222"), (some "383/148/179/347/143"), (some ⟨2013, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"383/148/179/347/143", ⟨2013, 10, 8, by decide +kernel⟩, ⟨["382/148/249"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2013, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/249/376/249"), (some "383/148/179/347/143"), (some ⟨2013, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"383/148/179/347/143", ⟨2013, 10, 8, by decide +kernel⟩, ⟨["382/148/249"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2013, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/249/376/265"), (some "383/148/179/347/143"), (some ⟨2013, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"383/148/179/347/143", ⟨2013, 10, 8, by decide +kernel⟩, ⟨["382/148/249"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2013, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/249/376/279"), (some "383/148/179/347/143"), (some ⟨2013, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"383/148/179/347/143", ⟨2013, 10, 8, by decide +kernel⟩, ⟨["382/148/249"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2013, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/249/376/294"), (some "383/148/179/347/143"), (some ⟨2013, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"383/148/179/347/143", ⟨2013, 10, 8, by decide +kernel⟩, ⟨["382/148/249"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2013, 10, 8, by decide +kernel⟩], 1),
  (⟨none, (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "382/148/279/375/249/370/15"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
