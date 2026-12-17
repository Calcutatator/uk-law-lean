import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/129/370/223"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/229"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/233"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/236"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/239"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/241"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/242"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/243"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/245"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/247"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/250"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/251"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/129/370/254"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/256"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/258"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/259"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/260"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/261"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/262"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/263"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/266"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/267"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/269"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/270"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/129/370/271"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/272"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/273"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/276"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/277"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/278"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/280"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/281"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/283"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/284"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/285"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/287"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/129/370/288"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/144/370/143"), (some "383/149/198/347/143"), (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/144/370/143"), none, (some ⟨2013, 12, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "382/148/194/375/144/370/143"), (some "383/148/220/347/222"), (some ⟨2014, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/144/370/143"), (some "383/148/220/347/248"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/144/370/143"), none, (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/144/370/0"), (some "383/148/60/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/144/370/143"), none, (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/164/370/265"), (some "383/148/182/347/143/365"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/148/182/347/143/365", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/164/370/265", "382/148/194/376/299"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/200/376/249"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/249"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/265"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/376/265"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/279"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/279"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/294"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/294"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/329/249/345"), (some "383/149/320/347/294"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/329/249/345"), (some "383/149/320/347/294"), (some ⟨2016, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/15"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/15"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/28"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/28"), (some "383/150/249/347/143/222"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/28"), (some "383/149/132/347/222/222"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/376/69"), (some "383/150/249/347/222/345"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/82"), (some "383/150/249/347/222/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/98/0"), (some "383/150/249/347/249/0/345"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/223"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/229"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/233"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/0/370/294"), (some "383/149/257/347/143/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/0/370/310"), (some "383/149/257/347/143/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/0/370/329"), (some "383/149/257/347/143/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/0/370/1"), (some "383/149/257/347/143/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/143/370/0"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/143/370/143"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/143/370/222"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/143/370/249"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/143/370/265"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/143/370/279"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/143/370/294"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/143/370/310"), (some "383/149/257/347/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/0"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/143"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/222"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/249"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/265"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/279"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/222/370/294"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/310"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/329"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/1"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/15"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/28"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/40"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/52"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/222/370/69"), (some "383/149/257/347/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/143"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/222"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/249"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
