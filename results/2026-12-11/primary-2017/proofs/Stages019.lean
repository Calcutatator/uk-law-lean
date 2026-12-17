import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/237"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/239"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/242"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/245"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/248"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/250"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/251"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/252"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/2"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/3"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/5"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/7"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/9"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/11"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/14"), (some "307/108/121/298/105/265"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/33"), (some "307/108/121/298/105/267"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/35"), (some "307/108/121/298/105/267"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/38"), (some "307/108/121/298/105/267"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/39"), (some "307/108/121/298/105/267"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/41"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/43"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/45"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/48"), (some "307/108/121/298/152/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/108/121/298/152/263", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/134/302/48"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/50"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/53"), (some "307/107/151/298/152/259"), (some ⟨2017, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/107/151/298/152/259", ⟨2017, 5, 2, by decide +kernel⟩, ⟨["306/107/134/302/53"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/54"), (some "307/112/131/298/105"), (some ⟨2021, 3, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/55"), (some "307/107/151/298/152/261"), (some ⟨2017, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/107/151/298/152/261", ⟨2017, 5, 2, by decide +kernel⟩, ⟨["306/107/134/302/55"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/56"), (some "307/107/151/298/152/263"), (some ⟨2017, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/107/151/298/152/263", ⟨2017, 5, 2, by decide +kernel⟩, ⟨["306/107/134/302/56"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/58"), (some "307/107/151/298/152/265"), (some ⟨2017, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/107/151/298/152/265", ⟨2017, 5, 2, by decide +kernel⟩, ⟨["306/107/134/302/58"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/60"), (some "307/107/151/298/152/267"), (some ⟨2017, 5, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/107/151/298/152/267", ⟨2017, 5, 2, by decide +kernel⟩, ⟨["306/107/134/302/60"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/61"), (some "307/108/160/298/152"), (some ⟨2018, 4, 17, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/108/160/298/152", ⟨2018, 4, 17, by decide +kernel⟩, ⟨["306/107/134/302/61"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/62"), (some "307/109/30/298/134/0"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/63"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/64"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/65"), (some "307/107/151/298/134/254"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/151/298/134/254", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["306/107/134/302/65"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/66"), (some "307/107/151/298/134/259"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/151/298/134/259", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["306/107/134/302/66"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/67"), (some "307/107/151/298/134/261"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/151/298/134/261", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["306/107/134/302/67"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/68"), (some "307/107/151/298/134/263"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/151/298/134/263", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["306/107/134/302/68"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/69"), (some "307/107/151/298/134/265"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/151/298/134/265", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["306/107/134/302/69"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/71"), (some "307/107/151/298/134/267"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/151/298/134/267", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["306/107/134/302/71"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/72"), (some "307/108/160/298/105"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/160/298/105", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["306/107/134/302/72"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/74"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/76"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/77"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/78"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/79"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/80"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/81"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/83"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/84"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/85"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/86"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/87"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/88"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/89"), (some "307/107/166/298/105"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/91"), (some "307/107/4/298/105"), (some ⟨2017, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/4/298/105", ⟨2017, 11, 13, by decide +kernel⟩, ⟨["306/107/134/302/91"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/92"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/94"), (some "287/108/56/257/105/254"), (some ⟨2018, 6, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/95"), (some "287/108/56/257/105/259"), (some ⟨2018, 6, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/97"), (some "287/108/56/257/105/261"), (some ⟨2018, 6, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/98"), (some "287/108/56/257/105/263"), (some ⟨2018, 6, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/99"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/100"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/101"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/0"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/105"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/134"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/152"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/169"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/181"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/197"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/217"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/232"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/1"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/22"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/40"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/59"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/70"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/82"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/90"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/96"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/102"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/103"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/106"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/119"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/120"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/122"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/123"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/125"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/127"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/128"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/130"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/132"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/135"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/136"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/137"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
