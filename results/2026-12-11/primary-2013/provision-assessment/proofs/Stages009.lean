import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/289"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/292"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/293"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/295"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/297"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/298"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/299"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/300"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/301"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/302"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/303"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/306"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/308"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/311"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/312"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/316"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/318"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/321"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/323"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/324"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/325"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/326"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/327"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/330"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/331"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/332"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/0"), (some "389/148/62/347/143/345"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/345", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/376/0"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/376/0"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/143"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/143"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/222"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/222"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/249"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/249"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/265"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/265"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/376/279"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/279"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/294"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/294"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/310"), (some "389/148/62/347/143/349"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/310"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/310"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/329"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/329"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/1"), (some "389/148/62/347/143/350"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/350", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/376/1"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/376/1"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/15"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/376/15"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/28"), (some "389/148/62/347/143/351"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/351", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/376/28"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/376/28"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/40"), (some "389/148/62/347/143/352"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/40"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/40"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/52"), (some "389/148/62/347/143/353"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/353", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/376/52"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/376/52"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/69"), (some "389/148/62/347/143/354"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/354", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/376/69"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/376/69"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/82"), (some "389/148/62/347/143/355"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/355", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/376/82"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/376/82"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/376/98"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/98/0"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/98/143"), (some "389/148/62/347/143/356"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/98/222"), (some "389/148/62/347/143/356"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/98/143"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/98/222"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/112"), (some "389/148/62/347/143/361"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/112"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/112"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/129"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/129"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/144"), (some "389/148/62/347/143/362"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/376/144"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/144"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/164"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/164"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/176"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/176"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/376/190"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/376/190"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/249/376/0"), (some "346/148/249/376/301/0/345"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/0/345", ⟨2013, 7, 30, by decide +kernel⟩, ⟨["346/148/249/376/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 7, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/143"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/222"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/249"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/249/376/265"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/279"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/294"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/310"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/329"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/1"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/15"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/28"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/40"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/52"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/69"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "346/148/249/376/82"), (some "346/148/249/376/301/143/345"), (some ⟨2013, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/249/376/301/143/345", ⟨2013, 9, 30, by decide +kernel⟩, ⟨["346/148/249/371/143", "346/148/249/376/143", "346/148/249/376/222", "346/148/249/376/249", "346/148/249/376/265", "346/148/249/376/279", "346/148/249/376/294", "346/148/249/376/310", "346/148/249/376/329", "346/148/249/376/1", "346/148/249/376/15", "346/148/249/376/28", "346/148/249/376/40", "346/148/249/376/52", "346/148/249/376/69", "346/148/249/376/82", "346/148/249/376/98", "346/148/249/376/112", "346/148/249/376/129", "346/148/249/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 9, 30, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
