import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/82/370/144"), (some "383/151/338/347/143"), (some ⟨2016, 10, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/164"), (some "383/151/338/347/143"), (some ⟨2016, 10, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/0"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/143"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/222"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/249"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/265"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/279"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/294"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/310"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/329"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/1"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/82/370/176"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/190"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/194"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/200"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/207"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/211"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/214"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/218"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/223"), (some "383/148/221/347/143/351"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/229"), (some "383/148/221/347/143/352"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/233"), (some "383/148/221/347/143/352"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/236"), (some "383/148/221/347/143/352"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/82/370/239"), (some "383/148/221/347/143/352"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/241"), (some "383/148/221/347/143/352"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/242"), (some "383/148/221/347/143/352"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/82/370/245"), (some "383/148/221/347/143/352"), (some ⟨2013, 12, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/98/370/0"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/143"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/222"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/249"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/265"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/279"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/294"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/310"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/98/370/329"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/1"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/15"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/28"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/40"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/52"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/69"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/82"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/98"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/112"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/129"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/144"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/98/370/164"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/176"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/190"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/194"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/200"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/207"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/211"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/214"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/218"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/223"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/229"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/233"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/98/370/236"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/239"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/241"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/242"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/243"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/245"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/98/370/247"), (some "383/149/205/347/143/349"), (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/205/347/143/349", ⟨2014, 2, 24, by decide +kernel⟩, ⟨["382/148/176/375/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/112/370/0"), (some "383/150/339/347/143/349"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/112/370/143"), (some "383/150/339/347/143/349"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/112/370/222"), (some "383/150/339/347/143/349"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/0"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/143"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/129/370/222"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/249"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/265"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/279"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/294"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/310"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/329"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/1"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/15"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/28"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/40"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/194"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/129/370/200"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/207"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/211"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/218"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/223"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/0"), (some "383/150/339/347/143/351"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/143"), (some "383/150/339/347/143/351"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/222"), (some "383/150/339/347/143/351"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/249"), (some "383/150/339/347/143/351"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/265"), (some "383/150/339/347/143/351"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/279"), (some "383/150/339/347/143/351"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/129/370/294"), (some "383/150/339/347/143/351"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
