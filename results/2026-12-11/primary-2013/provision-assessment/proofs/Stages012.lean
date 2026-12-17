import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/190"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/190"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/194"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/194"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/200"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/200"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/207"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/207"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/211"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/211"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/214"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/214"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/218"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/218"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/223"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/223"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/229"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/229"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/233"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/233"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/236"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/236"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/239"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/239"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/241"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/241"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/242"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/242"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/243"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/243"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/245"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/245"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/247"), (some "389/149/15/347/222/0/349"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/247"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/250"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/250"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/251"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/251"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/254"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/254"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/256"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/256"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/258"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/258"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/259"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/259"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/260"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/260"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/261"), (some "389/149/15/347/222/0/350"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/261"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/262"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/262"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/263"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/263"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/266"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/266"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/267"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/267"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/269"), (some "389/149/15/347/143/345"), (some ⟨2014, 1, 7, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/269"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/269"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/270"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/270"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/271"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/271"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/272"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/272"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/273"), (some "389/149/15/347/222/0/352"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/273"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/276"), (some "389/149/15/347/222/0/352"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/376/276"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/376/277"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/376/278"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/279/376/280"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/279/376/281"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/279/376/283"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/279/376/284"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/279/376/285"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/279/376/287"), (some "346/148/279/376/285/0"), (some ⟨2013, 11, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/279/376/285/0", ⟨2013, 11, 5, by decide +kernel⟩, ⟨["346/148/279/371/279", "346/148/279/376/277", "346/148/279/376/278", "346/148/279/376/280", "346/148/279/376/281", "346/148/279/376/283", "346/148/279/376/284", "346/148/279/376/285", "346/148/279/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/279/375/0/370/0"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/143"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/222"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/249"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/265"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/0/370/279"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/294"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/329"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/1"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/15"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/28"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/40"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/52"), (some "389/149/15/347/222/0/345"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/0/370/0"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/143"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/222"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/249"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
