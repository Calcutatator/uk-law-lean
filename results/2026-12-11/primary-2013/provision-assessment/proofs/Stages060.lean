import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/279/370/294"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/310"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/329"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/1"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/15"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/28"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/40"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/52"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/69"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/82"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/294/370/0"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/143"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/294/370/222"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/249"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/265"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/279"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/294"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/310"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/329"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/1"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/15"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/28"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/40"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/52"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/294/370/69"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/82"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/98"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/112"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/129"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/144"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/164"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/176"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/190"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/194"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/200"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/207"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/294/370/211"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/294/370/214"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/310/370/0"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/143"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/222"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/249"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/265"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/279"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/294"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/310"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/329"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/1"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/310/370/15"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/28"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/40"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/52"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/69"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/82"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/98"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/112"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/129"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/144"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/164"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/176"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/310/370/190"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/310/370/194"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/0"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/143"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/222"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/249"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/265"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/279"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/294"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/310"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/329"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/1"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/329/370/15"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/28"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/40"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/52"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/69"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/82"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/98"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/112"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/129"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/144"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/164"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/329/370/176"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/329/370/190"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/0"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/143"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/222"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/249"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/265"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/279"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/294"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/310"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/329"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/1"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/1/370/15"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
