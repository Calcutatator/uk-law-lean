import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/77/523/190"), (some "524/133/371/520/128/128/493"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/371/520/128/128/493", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/77/523/190"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/201"), (some "524/133/371/520/128/128/495"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/371/520/128/128/495", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/77/523/201"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/0/0"), (some "524/138/74/520/245"), (some ⟨2025, 9, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/138/74/520/245", ⟨2025, 9, 21, by decide +kernel⟩, ⟨["490/133/77/523/0/0", "490/133/77/523/0/128"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/77/523/0/128"), (some "524/138/74/520/245"), (some ⟨2025, 9, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/138/74/520/245", ⟨2025, 9, 21, by decide +kernel⟩, ⟨["490/133/77/523/0/0", "490/133/77/523/0/128"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "524/138/74/520/128"), (some ⟨2025, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "490/133/95/523/434"), (some "524/133/327/520/128/128/485"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/128/485", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["490/133/95/523/434"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/445"), (some "524/133/327/520/128/128/491"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/128/491", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["490/133/95/523/445"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/461"), (some "524/133/327/520/128/128/493"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/128/493", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["490/133/95/523/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/473"), (some "524/133/327/520/128/128/495"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/128/495", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["490/133/95/523/473"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/1"), (some "524/133/327/520/128/128/497"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/128/497", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["490/133/95/523/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/14"), (some "524/133/327/520/128/128/499"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/128/499", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["490/133/95/523/14"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/27"), (some "524/133/327/520/128/128/501"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/128/501", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["490/133/95/523/27"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/95/523/43"), (some "524/133/327/520/128/0/485"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/485", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/43"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/54"), (some "524/133/327/520/128/0/491"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/491", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/54"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/65"), (some "524/133/327/520/128/0/493"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/493", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/77"), (some "524/133/327/520/128/0/495"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/495", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/77"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/95"), (some "524/133/327/520/128/0/497"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/497", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/106"), (some "524/133/327/520/128/0/499"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/499", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/117"), (some "524/133/327/520/128/0/501"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/501", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/129"), (some "524/133/327/520/128/0/502"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/327/520/128/0/502", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["490/133/95/523/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/522/516/0"), (some "524/133/327/520/128/128/502"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/95/522/516/128"), (some "524/133/327/520/128/128/502"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/95/523/0"), (some "524/133/263/520/128/485"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/263/520/128/485", ⟨2020, 11, 5, by decide +kernel⟩, ⟨["490/133/95/523/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/128"), (some "524/133/263/520/128/491"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/263/520/128/491", ⟨2020, 11, 5, by decide +kernel⟩, ⟨["490/133/95/523/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 11, 5, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/95/523/245"), (some "524/133/263/520/128/493"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/263/520/128/493", ⟨2020, 11, 5, by decide +kernel⟩, ⟨["490/133/95/523/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "490/133/95/523/356"), (some "524/133/263/520/128/495"), (some ⟨2020, 11, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/263/520/128/495", ⟨2020, 11, 5, by decide +kernel⟩, ⟨["490/133/95/523/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 11, 5, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/65"), (some "524/135/61/520/128"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/135/61/520/128", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["490/133/106/523/65", "490/133/106/523/77"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/77"), (some "524/135/61/520/128"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/135/61/520/128", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["490/133/106/523/65", "490/133/106/523/77"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/128/0"), (some "524/134/404/520/128/485"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/404/520/128/485", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["490/133/106/523/128/0", "490/133/106/523/128/128", "490/133/106/523/128/245", "490/133/106/523/128/445"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/106/523/128/128"), (some "524/134/404/520/128/485"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/404/520/128/485", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["490/133/106/523/128/0", "490/133/106/523/128/128", "490/133/106/523/128/245", "490/133/106/523/128/445"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/106/523/128/245"), (some "524/134/404/520/128/485"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/404/520/128/485", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["490/133/106/523/128/0", "490/133/106/523/128/128", "490/133/106/523/128/245", "490/133/106/523/128/445"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/106/523/128/445"), (some "524/134/404/520/128/485"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/404/520/128/485", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["490/133/106/523/128/0", "490/133/106/523/128/128", "490/133/106/523/128/245", "490/133/106/523/128/445"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/106/523/128/356"), (some "524/134/404/520/128/491"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/106/523/461"), (some "524/134/304/520/128"), (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/304/520/128", ⟨2021, 10, 20, by decide +kernel⟩, ⟨["490/133/106/523/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 20, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/445"), (some "524/134/288/520/128"), (some ⟨2021, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/288/520/128", ⟨2021, 10, 11, by decide +kernel⟩, ⟨["490/133/106/523/445"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 11, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/128/417"), (some "524/134/171/520/128/485"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/171/520/128/485", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/106/523/128/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/106/523/245"), (some "524/134/171/520/128/491"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/171/520/128/491", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/106/523/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/473"), (some "524/134/171/520/128/493"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/171/520/128/493", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/106/523/473"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/1"), (some "524/134/171/520/128/495"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/171/520/128/495", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/106/523/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/14"), (some "524/134/171/520/128/497"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/171/520/128/497", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/106/523/14"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/27"), (some "524/134/171/520/128/499"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/171/520/128/499", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/106/523/27"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/43"), (some "524/134/171/520/128/501"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/171/520/128/501", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/106/523/43"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/106/523/128/356"), (some "524/133/382/520/245"), (some ⟨2020, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/0/356"), (some "529/134/427/488/128"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"529/134/427/488/128", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["527/133/0/523/0/356", "527/133/0/523/0/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "527/133/0/523/0/417"), (some "529/134/427/488/128"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"529/134/427/488/128", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["527/133/0/523/0/356", "527/133/0/523/0/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "527/133/0/523/0/0"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/0/128"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/0/245"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "527/133/0/523/128"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/245"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/356"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/417"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/434"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/445"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/473"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/1"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/14"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/522/516/0"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/522/516/128"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/522/516/245"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "527/133/0/522/516/356"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/522/516/417"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/522/516/434"), (some "529/133/466/488/128"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "527/133/0/523/461"), (some "529/136/38/488/128"), (some ⟨2023, 11, 16, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"529/136/38/488/128", ⟨2023, 11, 16, by decide +kernel⟩, ⟨["527/133/0/523/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 16, by decide +kernel⟩], 1),
  (⟨(some "527/133/128/523/356"), (some "529/135/25/488/356"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/445"), (some "529/133/421/520/128/485"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/485", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/445"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/461"), (some "529/133/421/520/128/491"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/491", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/473"), (some "529/133/421/520/128/493"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/493", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/473"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/1"), (some "529/133/455/520/356/497"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/27"), (some "529/133/421/520/128/495"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/495", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/27"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/43"), (some "529/133/421/520/128/497"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/497", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/43"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/54"), (some "529/133/421/520/128/499"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/499", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/54"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/523/65/0"), (some "529/133/455/520/356/499"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/65/128"), (some "529/133/455/520/356/499"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/65/245"), (some "529/133/82/520/417/485"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/65/245"), (some "529/133/265/520/245/485"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/65/245"), (some "529/133/455/520/356/501"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/106"), (some "529/133/421/520/128/501"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/501", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/117"), (some "529/133/421/520/128/502"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/502", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/146"), (some "529/133/421/520/128/503"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/503", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/157"), (some "529/133/421/520/128/508"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/508", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/157"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/168"), (some "529/133/82/520/417/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/168"), (some "529/133/421/520/128/509"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"529/133/421/520/128/509", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/168"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/0/523/179"), (some "529/133/82/520/417/493"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "529/133/82/520/417/495"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨none, (some "529/133/455/520/356/502"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "528/133/0/523/201/0"), (some "528/133/128/520/128/14/493"), (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "529/133/82/520/417/497"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "528/133/0/523/201/0/485"), (some "529/133/455/520/356/503"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/201/0/495"), (some "529/133/421/520/128/510"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"529/133/421/520/128/510", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/201/0/495"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "528/133/0/523/201/128"), (some "529/133/455/520/356/508"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/212"), (some "529/133/455/520/356/509"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/223"), (some "529/133/421/520/128/511"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/511", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/523/246"), (some "529/133/82/520/417/499"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/368/356"), (some "529/133/82/520/356/485"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"529/133/82/520/356/485", ⟨2020, 12, 31, by decide +kernel⟩, ⟨["528/133/0/523/368/356"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/0/523/368/356"), (some "529/133/82/520/417/501"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
