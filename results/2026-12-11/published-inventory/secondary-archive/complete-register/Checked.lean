import Std

private def cohorts : List (Nat × Nat × Nat × List (String × Nat)) := [
  (1200, 1947, 3140, [("nisro", 2833), ("uksro", 307)]),
  (1948, 1959, 11884, [("nisro", 2251), ("uksi", 9633)]),
  (1960, 1969, 10562, [("nisro", 2318), ("uksi", 8244)]),
  (1970, 1979, 17158, [("nisi", 164), ("nisr", 2016), ("nisro", 1390), ("ukmo", 3), ("uksi", 13585)]),
  (1980, 1989, 17662, [("nisi", 213), ("nisr", 3361), ("uksi", 14088)]),
  (1990, 1999, 22886, [("nisi", 198), ("nisr", 4100), ("ssi", 124), ("ukci", 14), ("ukmo", 1), ("uksi", 18421), ("wsi", 28)]),
  (2000, 2004, 13421, [("nisi", 57), ("nisr", 1765), ("ssi", 1901), ("ukci", 7), ("uksi", 8709), ("wsi", 982)]),
  (2005, 2009, 13585, [("nisi", 57), ("nisr", 2001), ("ssi", 2390), ("ukci", 18), ("uksi", 8120), ("wsi", 999)]),
  (2010, 2012, 12063, [("nisr", 1335), ("ssi", 1291), ("ukci", 12), ("uksi", 8611), ("wsi", 814)]),
  (2013, 2015, 11109, [("nisi", 1), ("nisr", 1056), ("ssi", 1188), ("ukci", 8), ("ukmo", 28), ("uksi", 7843), ("wsi", 985)]),
  (2016, 2019, 8261, [("nisi", 1), ("nisr", 1116), ("ssi", 1729), ("ukci", 1), ("ukmo", 86), ("uksi", 4204), ("wsi", 1124)]),
  (2020, 2023, 8820, [("nisr", 1205), ("ssi", 1746), ("ukmd", 1), ("ukmo", 5), ("uksi", 4605), ("wsi", 1258)]),
  (2024, 2025, 3928, [("nisr", 422), ("ssi", 800), ("uksi", 2247), ("wsi", 459)]),
  (2026, 2026, 2019, [("nisr", 216), ("ssi", 368), ("ukmo", 2), ("uksi", 1290), ("wsi", 143)])
]

private def published : List (String × Nat) := [("nisi", 691), ("nisr", 18593), ("nisro", 8792), ("ssi", 11537), ("ukci", 60), ("ukmd", 1), ("ukmo", 125), ("uksi", 109600), ("uksro", 307), ("wsi", 6792)]

private def countSeries (series : String) : Nat :=
  (cohorts.map fun (_, _, _, counts) => ((counts.filter (·.1 == series)).map Prod.snd).sum).sum

theorem catalogueYearRangesAreContiguous :
    cohorts.head?.map Prod.fst = some 1200 ∧
    cohorts.getLast?.map (fun (_, endYear, _, _) => endYear) = some 2026 ∧
    cohorts.all (fun (startYear, endYear, _, _) => startYear ≤ endYear) = true ∧
    (cohorts.zip (cohorts.drop 1)).all (fun (previous, next) => previous.2.1 + 1 == next.1) = true := by
  decide +kernel

theorem catalogueCountsMatchEveryPublisherSeries :
    cohorts.all (fun (_, _, n, counts) => (counts.map Prod.snd).sum == n) = true ∧
    published.all (fun (series, n) => countSeries series == n) = true ∧
    (cohorts.map (fun (_, _, n, _) => n)).sum = 156498 ∧
    (published.map Prod.snd).sum = 156498 := by decide +kernel
