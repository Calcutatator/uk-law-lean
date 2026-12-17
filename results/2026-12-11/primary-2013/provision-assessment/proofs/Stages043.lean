import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/376/200/143"), (some "383/148/182/347/143/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/345", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/200/0", "382/148/194/376/200/143", "382/148/194/376/200/249"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/200/249"), (some "383/148/182/347/143/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/345", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/200/0", "382/148/194/376/200/143", "382/148/194/376/200/249"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/200/222"), (some "383/149/253/347/143/0/345"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/207"), (some "383/149/253/347/143/0/345"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/211"), (some "383/148/182/347/143/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/349", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/211"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/218"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/223"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/229"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/233"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/236"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/239"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/241"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/376/242"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/243"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/245"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/247"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/250"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/251"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/254"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/256"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/258"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/259"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/260"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/261"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/376/262"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/263"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/266"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/267/0"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/267/143"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/267/222"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/267/249"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/267/265"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/271"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/272"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/273"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/276"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/376/277"), (some "383/149/253/347/143/0/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/280"), (some "383/149/253/347/222/345"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/281"), (some "383/149/253/347/222/349"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/284"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/284"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/376/284"), (some "383/148/60/347/143/351"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/287"), (some "383/148/182/347/143/350"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/148/182/347/143/350", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/287"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/376/288"), (some "383/149/253/347/222/350"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/289"), (some "383/148/182/347/143/351"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/351", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/289"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/292"), (some "383/148/182/347/143/352"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/148/182/347/143/352", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/292"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/376/293"), (some "383/148/182/347/143/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"383/148/182/347/143/353", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/293"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/295"), (some "383/148/182/347/143/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/354", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/295"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/376/297/0"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/376/297/143"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/376/297/222"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .whole⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/376/298/0"), (some "383/148/60/347/143/349"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/298/143"), (some "383/148/220/347/143/345"), (some ⟨2013, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/298/222"), (some "383/148/220/347/143/349"), (some ⟨2013, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/298/249"), (some "383/149/198/347/143"), (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/298/249"), none, (some ⟨2013, 12, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "382/148/194/376/298/249"), (some "383/148/220/347/222"), (some ⟨2014, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/298/249"), (some "383/148/220/347/248"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/298/249"), none, (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/298/249"), none, (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/376/299"), (some "383/148/182/347/143/365"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/148/182/347/143/365", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/164/370/265", "382/148/194/376/299"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/376/300"), none, (some ⟨2016, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/376/308"), (some "383/148/182/347/143/355"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"383/148/182/347/143/355", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/308", "382/148/194/376/311", "382/148/194/376/312", "382/148/194/376/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/311"), (some "383/148/182/347/143/355"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/355", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/308", "382/148/194/376/311", "382/148/194/376/312", "382/148/194/376/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/312"), (some "383/148/182/347/143/355"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/355", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/308", "382/148/194/376/311", "382/148/194/376/312", "382/148/194/376/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/316"), (some "383/148/182/347/143/355"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/182/347/143/355", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/308", "382/148/194/376/311", "382/148/194/376/312", "382/148/194/376/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/376/330/294"), (some "383/148/182/347/143/356"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"383/148/182/347/143/356", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/376/330/294"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/194/375/0/370/143"), (some "383/149/202/347/143"), (some ⟨2014, 3, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/222"), (some "383/149/202/347/143"), (some ⟨2014, 3, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/0"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/249"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/265"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/0/370/279"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/294"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/310"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/329"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/1"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/15"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/28"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/0/370/40"), (some "383/149/202/347/222/353"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/143/370/0"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/143"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/222"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/249"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/143/370/265"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/279"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/294"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/310"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/329"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/1"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/15"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/28"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/40"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/52"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/69"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/143/370/82"), (some "383/149/202/347/222/354"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/202/347/222/354", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/194/375/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
