import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/0/370/265"), (some "389/148/62/347/143/379/384"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/384", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/265"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/279"), (some "389/148/62/347/143/379/385"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/385", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/279"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/294"), (some "389/148/62/347/143/379/386"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/386", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/294"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/310"), (some "389/148/62/347/143/379/387"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/387", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/310"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/1"), (some "389/148/62/347/143/379/390"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/390", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/1", "346/148/222/375/0/370/15", "346/148/222/375/0/370/28"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/15"), (some "389/148/62/347/143/379/390"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/390", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/1", "346/148/222/375/0/370/15", "346/148/222/375/0/370/28"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/28"), (some "389/148/62/347/143/379/390"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/390", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/1", "346/148/222/375/0/370/15", "346/148/222/375/0/370/28"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/40"), (some "389/148/62/347/143/379/391"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/391", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/40"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/207"), (some "389/148/62/347/143/379/392"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/211"), (some "389/148/62/347/143/379/393"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/393", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/211"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/214"), (some "389/148/62/347/143/379/394"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/394", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/214"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/218/0"), (some "389/148/62/347/143/379/395"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/395", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/218/0"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/0/370/223"), (some "389/148/62/347/143/379/396"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/396", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/223"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/229"), (some "389/148/62/347/143/379/397"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/379/397", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/0/370/229"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/0/370/233"), (some "389/148/62/347/143/379/398"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/0"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/143"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/222"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/52"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/69"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/82"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/98"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/112"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/129"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/0/370/144"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/164"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/176"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/190"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/194"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/200"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/207"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/218/143"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/218/222"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/233"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/236"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/239"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/0/370/241"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/242"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/0/370/0"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/143"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/222"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/249"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/265"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/279"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/294"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/310"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/329"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/1"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/0/370/15"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/28"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/40"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/52"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/69"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/82"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/98"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/112"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/129"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/144"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/164"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/176"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/0/370/190"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/194"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/200"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/207"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/211"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/214"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/218"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/223"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/229"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/233"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/236"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/239"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/0/370/241"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/0/370/242"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/0"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/143"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/265"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/279"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/294"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/310"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/329"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/1"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/15"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/28"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/143/370/40"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/52"), none, (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/222"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/249"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/143/370/0"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/143"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/222"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/249"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/265"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/279"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/294"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/310"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
