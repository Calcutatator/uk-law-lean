import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/14/522/516/168"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/179"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/190"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/201"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/212"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/223"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/234"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/246"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/257"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/268"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/279"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/290"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/14/522/516/301"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/312"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/323"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/334"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/345"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/357"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/368"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/379"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/390"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/401"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/410"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/412"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/14/522/516/414"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/415"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/416"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/418"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/420"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/422"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/423"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/426"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/428"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/429"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/430"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/431"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/14/522/516/432"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/435"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/27/522/245/516/420"), (some "529/133/454/488/245"), (some ⟨2020, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/454/488/245", ⟨2020, 7, 18, by decide +kernel⟩, ⟨["528/133/27/522/245/516/420"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 7, 18, by decide +kernel⟩], 1),
  (⟨(some "528/133/54/523/17"), (some "529/135/424/520/128"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/135/424/520/128", ⟨2022, 5, 12, by decide +kernel⟩, ⟨["528/133/54/523/17"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "528/133/54/522/14/516/461"), (some "529/134/453/520/128"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/43"), (some "529/134/453/520/128"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/0"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/128"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/245"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/356"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/417"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/434"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/54/522/14/516/445"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/461"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/473"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/1"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/14"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/27"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/43"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/54"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/65"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/77"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/54/522/14/516/95"), (some "529/134/453/520/245"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/95/523/0"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/95/523/128"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/245"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/356"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/417"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/434"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/445"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/461"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/473"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/1"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/14"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/27"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/43"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/95/523/54"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/65"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/77"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/95"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/106"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/117"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/129"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/146"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/157"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/168"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/179"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/190"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/95/523/201"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/212"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/223"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/234"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/246"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/257"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/268"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/279"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/290"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/301"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/312"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/95/523/323"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"529/133/33/520/128", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["528/133/95"], ["528/133/95/522/157", "528/133/95/522/201", "528/133/95/522/223"]⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
