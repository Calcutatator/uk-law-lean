import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/267"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/269"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/269"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/270"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/270"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/271"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/271"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/272"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/272"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/273"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/273"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/276"), (some "389/148/114/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/276"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/277"), (some "389/148/114/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/277"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/278"), (some "389/148/114/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/278"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/280"), (some "389/148/114/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/280"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/281"), (some "389/148/114/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/281"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/283"), (some "389/148/114/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/283"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/284"), (some "389/148/114/347/222/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/284"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/285"), (some "389/148/114/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/285"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/287"), (some "389/148/114/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/287"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/288"), (some "389/148/114/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/288"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/289"), (some "389/148/114/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/289"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/292"), (some "389/148/114/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/292"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/293"), (some "389/148/114/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/293"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/295"), (some "389/148/114/347/222/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/295"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/297"), (some "389/148/114/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/297"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/298"), (some "389/148/114/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/298"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/299"), (some "389/148/114/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/299"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/300"), (some "389/148/114/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/300"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/301"), (some "389/148/114/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/301"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/302"), (some "389/148/114/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/302"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/303"), (some "389/148/114/347/222/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/303"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/306"), (some "389/148/114/347/222/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/306"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/308"), (some "389/148/114/347/222/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/308"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/311"), (some "389/148/114/347/222/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/311"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/312"), (some "389/148/114/347/222/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/312"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/316"), (some "389/148/114/347/222/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/316"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/318"), (some "389/148/114/347/222/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/318"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/321"), (some "389/148/224/347/143"), (some ⟨2013, 12, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"389/148/224/347/143", ⟨2013, 12, 3, by decide +kernel⟩, ⟨["346/148/0/371/249", "346/148/0/376/321", "346/148/0/376/323", "346/148/0/376/324", "346/148/0/376/325"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/0/376/321"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/323"), (some "389/148/224/347/143"), (some ⟨2013, 12, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"389/148/224/347/143", ⟨2013, 12, 3, by decide +kernel⟩, ⟨["346/148/0/371/249", "346/148/0/376/321", "346/148/0/376/323", "346/148/0/376/324", "346/148/0/376/325"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/0/376/323"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/324"), (some "389/148/224/347/143"), (some ⟨2013, 12, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"389/148/224/347/143", ⟨2013, 12, 3, by decide +kernel⟩, ⟨["346/148/0/371/249", "346/148/0/376/321", "346/148/0/376/323", "346/148/0/376/324", "346/148/0/376/325"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "346/148/0/376/324"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/325"), (some "389/148/224/347/143"), (some ⟨2013, 12, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"389/148/224/347/143", ⟨2013, 12, 3, by decide +kernel⟩, ⟨["346/148/0/371/249", "346/148/0/376/321", "346/148/0/376/323", "346/148/0/376/324", "346/148/0/376/325"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/325"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/326"), (some "346/148/0/376/2/143"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/143", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["346/148/0/376/326", "346/148/0/376/327", "346/148/0/376/330", "346/148/0/376/332", "346/148/0/376/333"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/327"), (some "346/148/0/376/2/143"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/143", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["346/148/0/376/326", "346/148/0/376/327", "346/148/0/376/330", "346/148/0/376/332", "346/148/0/376/333"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/330"), (some "346/148/0/376/2/143"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/143", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["346/148/0/376/326", "346/148/0/376/327", "346/148/0/376/330", "346/148/0/376/332", "346/148/0/376/333"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/331"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/332"), (some "346/148/0/376/2/143"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/143", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["346/148/0/376/326", "346/148/0/376/327", "346/148/0/376/330", "346/148/0/376/332", "346/148/0/376/333"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/333"), (some "346/148/0/376/2/143"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/143", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["346/148/0/376/326", "346/148/0/376/327", "346/148/0/376/330", "346/148/0/376/332", "346/148/0/376/333"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/334"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/335"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/337"), (some "389/149/110/347/143/350"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/337"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/341"), (some "389/148/3/347/143/350"), (some ⟨2013, 4, 26, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/341"), (some "389/148/3/347/222/345"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/341"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/342"), (some "389/148/3/347/143/351"), (some ⟨2013, 4, 26, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/342"), (some "389/148/3/347/222/349"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/342"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/343"), (some "389/149/110/347/143/351"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/343"), (some "389/148/114/347/222/356"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/343"), (some "346/148/0/376/2/249"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/2"), (some "346/148/0/376/2/0"), (some ⟨2013, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/0", ⟨2013, 3, 5, by decide +kernel⟩, ⟨["346/148/0/376/0", "346/148/0/376/2", "346/148/0/376/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 3, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/4"), (some "346/148/0/376/2/0"), (some ⟨2013, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/0", ⟨2013, 3, 5, by decide +kernel⟩, ⟨["346/148/0/376/0", "346/148/0/376/2", "346/148/0/376/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 3, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/375/0/370/0"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/143"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
