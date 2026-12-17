import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/69/370/310"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/329"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/1"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/15"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/28"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/40"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/52"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/69"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/82"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/98"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/112"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/129"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/69/370/144"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/164"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/176"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/190"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/194"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/200"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/207"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/211"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/214"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/218"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/223"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/229"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/69/370/233"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/236"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/239"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/241"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/242"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/243"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/245"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/247"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/250"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/251"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/254"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/256"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/69/370/258"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/259"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/260"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/261"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/262"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/263"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/266"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/267"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/269"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/270"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/271"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/272"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/82"), (some "383/149/253/347/222/351"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/15"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/52"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/69"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/82"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/98"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/112"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/129"), (some "383/149/253/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/0"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/143"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/222"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/249"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/98/370/265"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/279"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/1"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/28"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/40"), (some "383/148/182/347/143/364"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/182/347/143/364", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/194/375/98/370/0", "382/148/194/375/98/370/143", "382/148/194/375/98/370/222", "382/148/194/375/98/370/249", "382/148/194/375/98/370/265", "382/148/194/375/98/370/279", "382/148/194/375/98/370/1", "382/148/194/375/98/370/28", "382/148/194/375/98/370/40", "382/148/194/376/284"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/98/370/329"), (some "383/148/60/347/143/351"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/98/370/144"), (some "383/148/60/347/143/351"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/129/370/0"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/143"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/222"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/249"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/265"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/129/370/279"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/294"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/310"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/329"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/1"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/15"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/28"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/40"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/52"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/69"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/82"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/98"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/129/370/112"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/129"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/144"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/164"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/176"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/190"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/194"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/200"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/207"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/211"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/214"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/194/375/129/370/218"), (some "383/151/131/347/143"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/151/131/347/143", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["382/148/194/376/297"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
