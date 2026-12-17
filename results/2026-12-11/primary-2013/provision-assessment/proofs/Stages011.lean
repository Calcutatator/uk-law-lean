import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/265/376/176"), (some "346/148/265/376/164/249/351"), (some ⟨2013, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/265/376/164/249/351", ⟨2013, 9, 10, by decide +kernel⟩, ⟨["346/148/265/376/176"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 10, by decide +kernel⟩], 1),
  (⟨(some "346/148/265/376/222"), (some "389/150/93/347/222/345"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/345", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/222", "346/148/265/376/249", "346/148/265/376/265", "346/148/265/376/279"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/249"), (some "389/150/93/347/222/345"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/345", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/222", "346/148/265/376/249", "346/148/265/376/265", "346/148/265/376/279"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/265"), (some "389/150/93/347/222/345"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/345", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/222", "346/148/265/376/249", "346/148/265/376/265", "346/148/265/376/279"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/279"), (some "389/150/93/347/222/345"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/345", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/222", "346/148/265/376/249", "346/148/265/376/265", "346/148/265/376/279"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/294"), (some "389/150/93/347/143/345"), (some ⟨2015, 9, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"389/150/93/347/143/345", ⟨2015, 9, 12, by decide +kernel⟩, ⟨["346/148/265/376/294", "346/148/265/376/310", "346/148/265/376/329"], []⟩, (some [.wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/294"), (some "389/150/93/347/222/349"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"389/150/93/347/222/349", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/294", "346/148/265/376/310", "346/148/265/376/329"], []⟩, (some [.wales]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/310"), (some "389/150/93/347/143/345"), (some ⟨2015, 9, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"389/150/93/347/143/345", ⟨2015, 9, 12, by decide +kernel⟩, ⟨["346/148/265/376/294", "346/148/265/376/310", "346/148/265/376/329"], []⟩, (some [.wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/310"), (some "389/150/93/347/222/349"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"389/150/93/347/222/349", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/294", "346/148/265/376/310", "346/148/265/376/329"], []⟩, (some [.wales]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/329"), (some "389/150/93/347/143/345"), (some ⟨2015, 9, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"389/150/93/347/143/345", ⟨2015, 9, 12, by decide +kernel⟩, ⟨["346/148/265/376/294", "346/148/265/376/310", "346/148/265/376/329"], []⟩, (some [.wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/329"), (some "389/150/93/347/222/349"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"389/150/93/347/222/349", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/294", "346/148/265/376/310", "346/148/265/376/329"], []⟩, (some [.wales]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/1"), (some "389/150/93/347/222/350"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/350", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/1", "346/148/265/376/15", "346/148/265/376/28", "346/148/265/376/40"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/265/376/15"), (some "389/150/93/347/222/350"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/350", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/1", "346/148/265/376/15", "346/148/265/376/28", "346/148/265/376/40"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/28"), (some "389/150/93/347/222/350"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/350", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/1", "346/148/265/376/15", "346/148/265/376/28", "346/148/265/376/40"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/40"), (some "389/150/93/347/222/350"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/350", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/1", "346/148/265/376/15", "346/148/265/376/28", "346/148/265/376/40"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "389/150/93/347/222/351"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/351", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/52"], ["346/148/265/376/52/222/349"]⟩, (some [.wales]), .whole⟩], .targetUnresolved, [], 1),
  (⟨none, (some "389/150/93/347/143/349"), (some ⟨2015, 9, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/143/349", ⟨2015, 9, 12, by decide +kernel⟩, ⟨["346/148/265/376/69"], ["346/148/265/376/69/249/352"]⟩, (some [.wales]), .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "346/148/265/376/82"), (some "389/150/93/347/222/352"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/352", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/82", "346/148/265/376/98", "346/148/265/376/112", "346/148/265/376/129"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/98"), (some "389/150/93/347/222/352"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/352", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/82", "346/148/265/376/98", "346/148/265/376/112", "346/148/265/376/129"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/112"), (some "389/150/93/347/222/352"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/352", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/82", "346/148/265/376/98", "346/148/265/376/112", "346/148/265/376/129"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/129"), (some "389/150/93/347/222/352"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/222/352", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["346/148/265/376/82", "346/148/265/376/98", "346/148/265/376/112", "346/148/265/376/129"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/265/376/144"), (some "389/150/93/347/143/350"), (some ⟨2015, 9, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"389/150/93/347/143/350", ⟨2015, 9, 12, by decide +kernel⟩, ⟨["346/148/265/376/144"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/310"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/1"), (some "389/149/15/347/143/349"), (some ⟨2014, 1, 7, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/15"), (some "389/149/15/347/143/349"), (some ⟨2014, 1, 7, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/40"), (some "389/149/15/347/143/349"), (some ⟨2014, 1, 7, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/222"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/265"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/279"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/294"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/1"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/15"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/40"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/112"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/129"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/144"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/190"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/200"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/211"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/218"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/239"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/242"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/245"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/247"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/250"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/254"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/262"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/263"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/266"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/271"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/222/370/222"), (some "389/149/15/347/222/0/352"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/222/370/249"), (some "389/149/15/347/222/0/352"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/0"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/0"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/143"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/143"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/222"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/222"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/249"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/249"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/265"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/265"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/279"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/279"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/294"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/294"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/310"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/310"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/329"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/329"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/1"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/1"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/15"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/15"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/28"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/28"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/40"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/40"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/52"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/52"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/69"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/69"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/82"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/82"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/98"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/98"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/112"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/112"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/129"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/129"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/144"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/144"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/164"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/164"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/176"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/176"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
