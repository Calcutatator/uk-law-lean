import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/239"), (some "307/108/213/298/169/0/269"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/108/213/298/169/0/269", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/237", "306/107/120/301/169/292/239"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/227"), (some "307/108/213/298/169/105"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/169/105", ⟨2018, 4, 16, by decide +kernel⟩, ⟨["306/107/120/301/169/292/227"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/134"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/120"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/123"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/135"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/137"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/140"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/146"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/153"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/154"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/156"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/157"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/158"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/159"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/164"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/165"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/171"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/172"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/174"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/176"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/178"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/180"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/182"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/184"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/185"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/187"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/188"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/189"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/190"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/192"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/193"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/195"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/198"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/199"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/200"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/226"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/228"), (some "307/108/213/298/169/134/254/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/134"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/120"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/123"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/135"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/137"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/140"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/146"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/153"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/154"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/156"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/157"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/158"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/159"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/164"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/165"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/171"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/172"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/174"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/176"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/178"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/180"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/182"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/184"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/185"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/187"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/188"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/189"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/190"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/192"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/193"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/195"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/198"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/199"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/200"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/226"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/228"), (some "307/108/213/298/169/134/254/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/108/213/298/169/134/259/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "306/107/120/301/169/292/143"), (some "307/108/213/298/169/134/259/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/150"), (some "307/108/213/298/169/134/259/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/108/213/298/169/134/259/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "306/107/120/301/169/292/143"), (some "307/108/213/298/169/134/259/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/150"), (some "307/108/213/298/169/134/259/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/106/259"), (some "307/108/213/298/169/134/261"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/122/259"), (some "307/108/213/298/169/134/261"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/125"), (some "307/108/213/298/169/134/263/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/128"), (some "307/108/213/298/169/134/263/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/125"), (some "307/108/213/298/169/134/263/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/128"), (some "307/108/213/298/169/134/263/274"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/181"), (some "307/107/253/298/105/284"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/284", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/181", "306/107/120/301/169/292/197", "306/107/120/301/169/292/217"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/197"), (some "307/107/253/298/105/284"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/284", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/181", "306/107/120/301/169/292/197", "306/107/120/301/169/292/217"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/217"), (some "307/107/253/298/105/284"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/284", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/181", "306/107/120/301/169/292/197", "306/107/120/301/169/292/217"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/232"), (some "307/107/253/298/105/286"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/286", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/232"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/1"), (some "307/107/253/298/105/289"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/289", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/1", "306/107/120/301/169/292/22", "306/107/120/301/169/292/40"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/22"), (some "307/107/253/298/105/289"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/289", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/1", "306/107/120/301/169/292/22", "306/107/120/301/169/292/40"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/40"), (some "307/107/253/298/105/289"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/289", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/1", "306/107/120/301/169/292/22", "306/107/120/301/169/292/40"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/59"), (some "307/107/253/298/105/291"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/291", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/59"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/96"), (some "307/107/253/298/105/295"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/295", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/96"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/147"), (some "307/107/253/298/105/297"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/297", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/147"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
