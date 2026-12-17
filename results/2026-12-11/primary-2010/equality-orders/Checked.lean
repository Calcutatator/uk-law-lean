import UKLaw.Legislation.EqualityOrders2010

open UKLaw.Legislation.EqualityOrders2010
set_option maxHeartbeats 8000000

private def cutoff : Std.Time.PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
example : (⟨2016, 3, 23, by decide +kernel⟩ : Std.Time.PlainDate).addMonthsClip 2 = scotlandPower := by decide +kernel
example : walesPower = ⟨2018, 4, 1, by decide +kernel⟩ := by decide +kernel
example : powerDay 403 = ⟨2016, 5, 23, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 403) ⟨2017, 11, 21, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 403 2 ⟨2017, 11, 21, by decide +kernel⟩ = some ⟨2018, 4, 1, by decide +kernel⟩ := by decide +kernel
example : powerDay 1736 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 1736) ⟨2010, 7, 5, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 1736 2 ⟨2010, 7, 5, by decide +kernel⟩ = some ⟨2010, 7, 6, by decide +kernel⟩ := by decide +kernel
example : appointment 1736 3 ⟨2010, 7, 5, by decide +kernel⟩ = some ⟨2010, 7, 6, by decide +kernel⟩ := by decide +kernel
example : powerDay 1966 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 1966) ⟨2010, 8, 3, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 1966 2 ⟨2010, 8, 3, by decide +kernel⟩ = some ⟨2010, 8, 4, by decide +kernel⟩ := by decide +kernel
example : appointment 1966 3 ⟨2010, 8, 3, by decide +kernel⟩ = some ⟨2010, 8, 4, by decide +kernel⟩ := by decide +kernel
example : powerDay 2191 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 2191) ⟨2010, 9, 2, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 2191 2 ⟨2010, 9, 2, by decide +kernel⟩ = some ⟨2010, 9, 3, by decide +kernel⟩ := by decide +kernel
example : powerDay 2317 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 2317) ⟨2010, 9, 20, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 2317 2 ⟨2010, 9, 20, by decide +kernel⟩ = some ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
example : appointment 2317 3 ⟨2010, 9, 20, by decide +kernel⟩ = some ⟨2011, 3, 18, by decide +kernel⟩ := by decide +kernel
example : powerDay 1066 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 1066) ⟨2011, 4, 4, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 1066 2 ⟨2011, 4, 4, by decide +kernel⟩ = some ⟨2011, 4, 5, by decide +kernel⟩ := by decide +kernel
example : powerDay 1636 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 1636) ⟨2011, 7, 4, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 1636 2 ⟨2011, 7, 4, by decide +kernel⟩ = some ⟨2011, 7, 11, by decide +kernel⟩ := by decide +kernel
example : powerDay 2646 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 2646) ⟨2011, 11, 3, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 2646 2 ⟨2011, 11, 3, by decide +kernel⟩ = some ⟨2011, 12, 5, by decide +kernel⟩ := by decide +kernel
example : powerDay 96 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 96) ⟨2011, 1, 17, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 96 2 ⟨2011, 1, 17, by decide +kernel⟩ = some ⟨2011, 1, 18, by decide +kernel⟩ := by decide +kernel
example : appointment 96 3 ⟨2011, 1, 17, by decide +kernel⟩ = some ⟨2011, 4, 6, by decide +kernel⟩ := by decide +kernel
example : powerDay 1569 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 1569) ⟨2012, 6, 18, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 1569 2 ⟨2012, 6, 18, by decide +kernel⟩ = some ⟨2012, 6, 19, by decide +kernel⟩ := by decide +kernel
example : appointment 1569 3 ⟨2012, 6, 18, by decide +kernel⟩ = some ⟨2012, 10, 1, by decide +kernel⟩ := by decide +kernel
example : powerDay 2184 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 2184) ⟨2012, 8, 22, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 2184 2 ⟨2012, 8, 22, by decide +kernel⟩ = some ⟨2012, 9, 1, by decide +kernel⟩ := by decide +kernel
example : powerDay 839 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 839) ⟨2016, 8, 9, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 839 2 ⟨2016, 8, 9, by decide +kernel⟩ = some ⟨2016, 8, 22, by decide +kernel⟩ := by decide +kernel
example : powerDay 107 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 107) ⟨2017, 2, 7, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 107 2 ⟨2017, 2, 7, by decide +kernel⟩ = some ⟨2017, 4, 6, by decide +kernel⟩ := by decide +kernel
example : powerDay 1322 = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 1322) ⟨2021, 11, 19, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 1322 3 ⟨2021, 11, 19, by decide +kernel⟩ = some ⟨2021, 11, 20, by decide +kernel⟩ := by decide +kernel
example : powerDay 1469 = ⟨2018, 4, 1, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 1469) ⟨2019, 11, 19, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 1469 2 ⟨2019, 11, 19, by decide +kernel⟩ = some ⟨2019, 11, 22, by decide +kernel⟩ := by decide +kernel
example : powerDay 298 = ⟨2018, 4, 1, by decide +kernel⟩ := by decide +kernel
example : (compare (powerDay 298) ⟨2021, 3, 11, by decide +kernel⟩).isLE = true := by decide +kernel
example : appointment 298 2 ⟨2021, 3, 11, by decide +kernel⟩ = some ⟨2021, 3, 31, by decide +kernel⟩ := by decide +kernel
example : originalNumber 1 = none := by decide +kernel
example : originalNumber 2 = none := by decide +kernel
example : originalNumber 3 = none := by decide +kernel
example : originalNumber 4 = none := by decide +kernel
example : originalNumber 5 = none := by decide +kernel
example : originalNumber 6 = none := by decide +kernel
example : originalNumber 7 = none := by decide +kernel
example : originalNumber 8 = none := by decide +kernel
example : originalNumber 9 = some 1 := by decide +kernel
example : originalNumber 10 = some 2 := by decide +kernel
example : originalNumber 11 = some 3 := by decide +kernel
example : originalNumber 12 = some 4 := by decide +kernel
example : originalNumber 13 = none := by decide +kernel
example : originalNumber 14 = none := by decide +kernel
example : originalNumber 15 = some 5 := by decide +kernel
example : originalNumber 16 = none := by decide +kernel
example : originalNumber 17 = none := by decide +kernel
example : originalNumber 18 = none := by decide +kernel
example : originalNumber 19 = none := by decide +kernel
example : originalNumber 20 = none := by decide +kernel
example : originalNumber 21 = none := by decide +kernel
example : originalNumber 22 = none := by decide +kernel
example : originalNumber 23 = none := by decide +kernel
example : originalNumber 24 = none := by decide +kernel
example : originalNumber 25 = none := by decide +kernel
example : originalNumber 26 = none := by decide +kernel
example : originalNumber 27 = none := by decide +kernel
example : originalNumber 28 = none := by decide +kernel
example : originalNumber 29 = none := by decide +kernel
example : originalNumber 30 = none := by decide +kernel
example : originalNumber 31 = none := by decide +kernel
example : originalNumber 32 = none := by decide +kernel
example : originalNumber 33 = none := by decide +kernel
example : originalNumber 34 = none := by decide +kernel
example : originalNumber 35 = none := by decide +kernel
example : originalNumber 36 = none := by decide +kernel
example : originalNumber 37 = none := by decide +kernel
example : originalNumber 38 = none := by decide +kernel
example : originalNumber 39 = none := by decide +kernel
example : originalNumber 40 = none := by decide +kernel
example : originalNumber 41 = none := by decide +kernel
example : originalNumber 42 = none := by decide +kernel
example : originalNumber 43 = none := by decide +kernel
example : originalNumber 44 = none := by decide +kernel
example : originalNumber 45 = none := by decide +kernel
example : originalNumber 46 = none := by decide +kernel
example : originalNumber 47 = none := by decide +kernel
example : originalNumber 48 = none := by decide +kernel
example : originalNumber 49 = none := by decide +kernel
example : originalNumber 50 = none := by decide +kernel
example : originalNumber 51 = none := by decide +kernel
example : originalNumber 52 = none := by decide +kernel
example : originalNumber 53 = none := by decide +kernel
example : originalNumber 54 = none := by decide +kernel
example : originalNumber 55 = none := by decide +kernel
example : originalNumber 56 = none := by decide +kernel
example : originalNumber 57 = none := by decide +kernel
example : originalNumber 58 = none := by decide +kernel
example : originalNumber 59 = none := by decide +kernel
example : originalNumber 60 = none := by decide +kernel
example : originalNumber 61 = some 6 := by decide +kernel
example : originalNumber 62 = some 7 := by decide +kernel
example : originalNumber 63 = some 8 := by decide +kernel
example : originalNumber 64 = some 9 := by decide +kernel
example : originalNumber 65 = some 10 := by decide +kernel
example : originalNumber 66 = some 11 := by decide +kernel
example : originalNumber 67 = some 12 := by decide +kernel
example : originalNumber 68 = some 13 := by decide +kernel
example : originalNumber 69 = some 14 := by decide +kernel
example : originalNumber 70 = some 15 := by decide +kernel
example : originalNumber 71 = some 16 := by decide +kernel
example : originalNumber 72 = some 17 := by decide +kernel
example : originalNumber 73 = some 18 := by decide +kernel
example : originalNumber 74 = some 19 := by decide +kernel
example : originalNumber 75 = some 20 := by decide +kernel
example : originalNumber 76 = some 21 := by decide +kernel
example : originalNumber 77 = some 22 := by decide +kernel
example : originalNumber 78 = some 23 := by decide +kernel
example : originalNumber 79 = some 24 := by decide +kernel
example : originalNumber 80 = some 25 := by decide +kernel
example : originalNumber 81 = some 26 := by decide +kernel
example : originalNumber 82 = some 27 := by decide +kernel
example : originalNumber 83 = some 28 := by decide +kernel
example : originalNumber 84 = some 29 := by decide +kernel
example : originalNumber 85 = some 30 := by decide +kernel
example : originalNumber 86 = none := by decide +kernel
example : originalNumber 87 = none := by decide +kernel
example : originalNumber 88 = none := by decide +kernel
example : originalNumber 89 = none := by decide +kernel
example : originalNumber 90 = none := by decide +kernel
example : originalNumber 91 = none := by decide +kernel
example : originalNumber 92 = none := by decide +kernel
example : originalNumber 93 = none := by decide +kernel
example : originalNumber 94 = none := by decide +kernel
example : originalNumber 95 = none := by decide +kernel
example : originalNumber 96 = none := by decide +kernel
example : originalNumber 97 = none := by decide +kernel
example : originalNumber 98 = none := by decide +kernel
example : originalNumber 99 = none := by decide +kernel
example : originalNumber 100 = none := by decide +kernel
example : originalNumber 101 = none := by decide +kernel
example : originalNumber 102 = none := by decide +kernel
example : originalNumber 103 = none := by decide +kernel
example : originalNumber 104 = none := by decide +kernel
example : originalNumber 105 = none := by decide +kernel
example : originalNumber 106 = none := by decide +kernel
example : originalNumber 107 = none := by decide +kernel
private def englandGroups : List Group := [
  ⟨true, [], .noWholeAuthorityLocated, 172⟩,
  ⟨true, [], .noWholeAuthorityLocated, 436⟩,
  ⟨true, [], .noWholeAuthorityLocated, 88⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 5⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 11⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 56⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 2⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 27⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 12⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 4⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 7⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 16⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 24⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 9, 3, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 39⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 25⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 17⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 15⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2017, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩, 32⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 13⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2017, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 3⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 204⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 19⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 19⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 58⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 49⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 69⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 83⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 51⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 11⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 53⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 73⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 70⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 13⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 56⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 275⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 57⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 12⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 15⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 43⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 5⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 500⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 20⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 166⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 33⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 18⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 8⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 75⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 202⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 187⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 18⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 30⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 171⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 44⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 45⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 36⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 85⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 16⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 29⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 57⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 3⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 253⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 17⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 8⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 33⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 25⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 47⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 22⟩,
  ⟨true, [⟨⟨2011, 3, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 20⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .remainder, true⟩, ⟨⟨2011, 1, 18, by decide +kernel⟩, .qualified, true⟩], .fullyStartedBy ⟨2011, 4, 5, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 47⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 7, 11, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 7, 11, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 50⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩, 22⟩,
  ⟨true, [⟨⟨2012, 6, 19, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2012, 6, 19, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2016, 8, 22, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2016, 8, 22, by decide +kernel⟩, 18⟩]
example : valid cutoff englandGroups 4955 = true := by decide +kernel
example : counts englandGroups = [2704, 1381, 0, 870] := by decide +kernel
private def walesGroups : List Group := [
  ⟨true, [], .noWholeAuthorityLocated, 172⟩,
  ⟨true, [], .noWholeAuthorityLocated, 382⟩,
  ⟨true, [], .noWholeAuthorityLocated, 88⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 5⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 11⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 56⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 2⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 27⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 12⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 4⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 7⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 16⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 24⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 9, 3, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 39⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 25⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 17⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 15⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2017, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩, 32⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 13⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2017, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 3⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 204⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 19⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 19⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 58⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 49⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 69⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 83⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 51⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 11⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 53⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 73⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 70⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 13⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 56⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 275⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 57⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 12⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 15⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 43⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 5⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 500⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 20⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 166⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 33⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 18⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 8⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 75⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 202⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 187⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 18⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 30⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 171⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 44⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 45⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 36⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 85⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 16⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 29⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 57⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 3⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 253⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 17⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 8⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 33⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 25⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 47⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 22⟩,
  ⟨true, [⟨⟨2011, 3, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 20⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .remainder, true⟩, ⟨⟨2011, 1, 18, by decide +kernel⟩, .qualified, true⟩], .fullyStartedBy ⟨2011, 4, 5, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 47⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 7, 11, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 7, 11, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 50⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩, 22⟩,
  ⟨true, [⟨⟨2012, 6, 19, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2012, 6, 19, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2016, 8, 22, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2016, 8, 22, by decide +kernel⟩, 18⟩,
  ⟨true, [⟨⟨2019, 11, 22, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 33⟩,
  ⟨true, [⟨⟨2021, 3, 31, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 20⟩,
  ⟨true, [⟨⟨2021, 3, 31, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩]
example : valid cutoff walesGroups 4955 = true := by decide +kernel
example : counts walesGroups = [2704, 1381, 0, 870] := by decide +kernel
private def scotlandGroups : List Group := [
  ⟨false, [], .outsidePublishedExtent, 34⟩,
  ⟨true, [], .noWholeAuthorityLocated, 172⟩,
  ⟨true, [], .noWholeAuthorityLocated, 372⟩,
  ⟨true, [], .noWholeAuthorityLocated, 88⟩,
  ⟨true, [⟨⟨2018, 4, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 15⟩,
  ⟨true, [⟨⟨2018, 4, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 33⟩,
  ⟨true, [⟨⟨2018, 4, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 5⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 11⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 56⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 2⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 27⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 12⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 4⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 7⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 16⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 24⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 8, 4, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 9, 3, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 39⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 25⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 17⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 15⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2017, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩, 32⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 13⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2017, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 3⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 204⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 19⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 58⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 49⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 69⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 83⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 51⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 4, 5, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 11⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 53⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 73⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 70⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 13⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 56⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 275⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 57⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 12⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 15⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 43⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩], .noWholeAuthorityLocated, 5⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 500⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 20⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 166⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 33⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 18⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 8⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 75⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 202⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 187⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 18⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 30⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 171⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 44⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 9, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 45⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 36⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 85⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 16⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 29⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 57⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 52⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 3⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 253⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 10⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 17⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 8⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 33⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 25⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 3, 18, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 3, 18, by decide +kernel⟩, 47⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 22⟩,
  ⟨true, [⟨⟨2011, 3, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 3, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 20⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .remainder, true⟩, ⟨⟨2011, 1, 18, by decide +kernel⟩, .qualified, true⟩], .fullyStartedBy ⟨2011, 4, 5, by decide +kernel⟩, 6⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 5, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 4, 5, by decide +kernel⟩, 47⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 7, 11, by decide +kernel⟩, 23⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 7, 11, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 7, 11, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 12, 5, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 12, 5, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 50⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2011, 1, 18, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2011, 1, 18, by decide +kernel⟩, 1⟩,
  ⟨true, [⟨⟨2011, 4, 6, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩, 22⟩,
  ⟨true, [⟨⟨2012, 6, 19, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2012, 6, 19, by decide +kernel⟩, 21⟩,
  ⟨true, [⟨⟨2016, 8, 22, by decide +kernel⟩, .whole, true⟩], .wholeStarted ⟨2016, 8, 22, by decide +kernel⟩, 18⟩]
example : valid cutoff scotlandGroups 4955 = true := by decide +kernel
example : counts scotlandGroups = [2685, 1381, 34, 855] := by decide +kernel
private def northernIrelandGroups : List Group := [
  ⟨false, [], .outsidePublishedExtent, 4931⟩,
  ⟨true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨true, [⟨⟨2010, 7, 6, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2010, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2010, 10, 1, by decide +kernel⟩, 17⟩,
  ⟨true, [⟨⟨2010, 10, 1, by decide +kernel⟩, .qualified, true⟩, ⟨⟨2012, 10, 1, by decide +kernel⟩, .remainder, true⟩], .fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩, 2⟩]
example : valid cutoff northernIrelandGroups 4955 = true := by decide +kernel
example : counts northernIrelandGroups = [0, 19, 4931, 5] := by decide +kernel
example : 533 + 114 = 647 := by decide +kernel
example : 51 + 34 + 50 = 135 := by decide +kernel
example : article1322 .established .established .established = .established := by decide +kernel
example : article1322 .ruledOut .established .established = .ruledOut := by decide +kernel
example : article1322 .established .unverified .established = .unverified := by decide +kernel
example : devolved true .duty ⟨2018, 3, 31, by decide +kernel⟩ .established .established = .ruledOut := by decide +kernel
example : devolved true .duty ⟨2018, 4, 1, by decide +kernel⟩ .established .established = .established := by decide +kernel
example : devolved true .duty ⟨2018, 4, 1, by decide +kernel⟩ .unverified .unverified = .unverified := by decide +kernel
example : devolved false .ministerialPower ⟨2019, 11, 21, by decide +kernel⟩ .established .established = .ruledOut := by decide +kernel
example : devolved false .ministerialPower ⟨2019, 11, 22, by decide +kernel⟩ .established .established = .established := by decide +kernel
example : devolved false .ministerialPower ⟨2019, 11, 22, by decide +kernel⟩ .unverified .unverified = .unverified := by decide +kernel
example : devolved false .duty ⟨2021, 3, 30, by decide +kernel⟩ .established .established = .ruledOut := by decide +kernel
example : devolved false .duty ⟨2021, 3, 31, by decide +kernel⟩ .established .established = .established := by decide +kernel
example : devolved false .duty ⟨2021, 3, 31, by decide +kernel⟩ .unverified .unverified = .unverified := by decide +kernel
example : devolved false .enforcement ⟨2021, 3, 30, by decide +kernel⟩ .established .established = .ruledOut := by decide +kernel
example : devolved false .enforcement ⟨2021, 3, 31, by decide +kernel⟩ .established .established = .established := by decide +kernel
example : devolved false .enforcement ⟨2021, 3, 31, by decide +kernel⟩ .unverified .unverified = .unverified := by decide +kernel
example : devolved false .duty ⟨2019, 11, 22, by decide +kernel⟩ .established .established = .ruledOut := by decide +kernel
example : preservedBefore generalStart = false := by decide +kernel
example : enforcementBridge ⟨2010, 9, 30, by decide +kernel⟩ generalStart .established .established = .established := by decide +kernel
example : enforcementBridge ⟨2010, 9, 30, by decide +kernel⟩ generalStart .unverified .established = .unverified := by decide +kernel
example : preservedSaving .unverified = .unverified := by decide +kernel
example : maritimeDelay 67 .established .ruledOut .ruledOut .ruledOut .ruledOut = .established := by decide +kernel
example : maritimeDelay 67 .established .ruledOut .ruledOut .ruledOut .established = .ruledOut := by decide +kernel
example : maritimeDelay 67 .established .established .ruledOut .ruledOut .established = .established := by decide +kernel
example : maritimeDelay 15 .established .unverified .ruledOut .ruledOut .established = .unverified := by decide +kernel
example : maritimeDelay 19 .established .established .ruledOut .ruledOut .ruledOut = .ruledOut := by decide +kernel
example : scheduleAgeDay true true = ⟨2012, 10, 1, by decide +kernel⟩ := by decide +kernel
example : scheduleAgeDay false true = generalStart := by decide +kernel
