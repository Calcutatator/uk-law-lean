import UKLaw.Legislation.ScottishMinimumPrice2012

open UKLaw.Legislation.ScottishMinimumPrice2012

namespace UKLaw.CheckedScottishMinimumPrice2012

theorem check001 : orderPowers = ⟨2017, 12, 6, by decide +kernel⟩ := by decide +kernel
theorem check002 : full = ⟨2018, 5, 1, by decide +kernel⟩ := by decide +kernel
theorem check003 : tradeChange = ⟨2020, 4, 3, by decide +kernel⟩ := by decide +kernel
theorem check004 : continuationEffective = ⟨2024, 4, 30, by decide +kernel⟩ := by decide +kernel
theorem check005 : increased = ⟨2024, 9, 30, by decide +kernel⟩ := by decide +kernel
theorem check006 : assent = ⟨2012, 6, 29, by decide +kernel⟩ := by decide +kernel
theorem check007 : through = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
theorem check008 : continuationMade = ⟨2024, 4, 23, by decide +kernel⟩ := by decide +kernel
theorem check009 : lastFive = ⟨2023, 4, 30, by decide +kernel⟩ := by decide +kernel
theorem check010 : lastSix = ⟨2024, 4, 30, by decide +kernel⟩ := by decide +kernel
theorem check011 : commencement 1 assent = .awaiting := by decide +kernel
theorem check012 : commencement 2 assent = .awaiting := by decide +kernel
theorem check013 : commencement 3 assent = .awaiting := by decide +kernel
theorem check014 : commencement 4 assent = .awaiting := by decide +kernel
theorem check015 : commencement 5 assent = .fullyStarted := by decide +kernel
theorem check016 : commencement 6 assent = .fullyStarted := by decide +kernel
theorem check017 : commencement 1 orderPowers = .orderMakingOnly := by decide +kernel
theorem check018 : commencement 2 orderPowers = .awaiting := by decide +kernel
theorem check019 : commencement 3 orderPowers = .awaiting := by decide +kernel
theorem check020 : commencement 4 orderPowers = .awaiting := by decide +kernel
theorem check021 : commencement 5 orderPowers = .fullyStarted := by decide +kernel
theorem check022 : commencement 6 orderPowers = .fullyStarted := by decide +kernel
theorem check023 : commencement 1 full = .fullyStarted := by decide +kernel
theorem check024 : commencement 2 full = .fullyStarted := by decide +kernel
theorem check025 : commencement 3 full = .fullyStarted := by decide +kernel
theorem check026 : commencement 4 full = .fullyStarted := by decide +kernel
theorem check027 : commencement 5 full = .fullyStarted := by decide +kernel
theorem check028 : commencement 6 full = .fullyStarted := by decide +kernel
theorem check029 : commencement 1 (orderPowers.addDays (-1)) = .awaiting := by decide +kernel
theorem check030 : commencement 1 (full.addDays (-1)) = .orderMakingOnly := by decide +kernel
theorem check031 : commencement 5 (assent.addDays (-1)) = .awaiting := by decide +kernel
theorem check032 : timely lastFive = false := by decide +kernel
theorem check033 : timely (lastFive.addDays 1) = true := by decide +kernel
theorem check034 : timely continuationMade = true := by decide +kernel
theorem check035 : timely lastSix = true := by decide +kernel
theorem check036 : timely (lastSix.addDays 1) = false := by decide +kernel
theorem check037 : continued = true := by decide +kernel
theorem check038 : rateWith false lastSix .ruledOut = .pence 50 := by decide +kernel
theorem check039 : rateWith false (lastSix.addDays 1) .ruledOut = .outsidePeriod := by decide +kernel
theorem check040 : rate orderPowers .ruledOut = .outsidePeriod := by decide +kernel
theorem check041 : rate (full.addDays (-1)) .ruledOut = .outsidePeriod := by decide +kernel
theorem check042 : rate full .unverified = .pence 50 := by decide +kernel
theorem check043 : rate (tradeChange.addDays (-1)) .established = .pence 50 := by decide +kernel
theorem check044 : rate tradeChange .established = .excludedTrade := by decide +kernel
theorem check045 : rate tradeChange .unverified = .unresolved := by decide +kernel
theorem check046 : rate (lastSix.addDays 1) .ruledOut = .pence 50 := by decide +kernel
theorem check047 : rate (increased.addDays (-1)) .ruledOut = .pence 50 := by decide +kernel
theorem check048 : rate increased .ruledOut = .pence 65 := by decide +kernel
theorem check049 : rate through .ruledOut = .pence 65 := by decide +kernel
theorem check050 : rate through .established = .excludedTrade := by decide +kernel
theorem check051 : rate (through.addDays 1) .ruledOut = .unresolved := by decide +kernel
theorem check052 : leastPence 50 4000 700 = 1400 := by decide +kernel
theorem check053 : assess full .premises .ruledOut ⟨.established, .established, some 4000, some 100⟩ 700 (.alone 1399) = .below 1400 := by decide +kernel
theorem check054 : assess full .occasional .ruledOut ⟨.established, .established, some 4000, some 100⟩ 700 (.singlePrice 1400) = .meets 1400 := by decide +kernel
theorem check055 : leastPence 50 1200 750 = 450 := by decide +kernel
theorem check056 : assess full .premises .ruledOut ⟨.established, .established, some 1200, some 100⟩ 750 (.alone 449) = .below 450 := by decide +kernel
theorem check057 : assess full .occasional .ruledOut ⟨.established, .established, some 1200, some 100⟩ 750 (.singlePrice 450) = .meets 450 := by decide +kernel
theorem check058 : leastPence 50 1250 750 = 469 := by decide +kernel
theorem check059 : assess full .premises .ruledOut ⟨.established, .established, some 1250, some 100⟩ 750 (.alone 468) = .below 469 := by decide +kernel
theorem check060 : assess full .occasional .ruledOut ⟨.established, .established, some 1250, some 100⟩ 750 (.singlePrice 469) = .meets 469 := by decide +kernel
theorem check061 : leastPence 50 450 440 = 99 := by decide +kernel
theorem check062 : assess full .premises .ruledOut ⟨.established, .established, some 450, some 100⟩ 440 (.alone 98) = .below 99 := by decide +kernel
theorem check063 : assess full .occasional .ruledOut ⟨.established, .established, some 450, some 100⟩ 440 (.singlePrice 99) = .meets 99 := by decide +kernel
theorem check064 : leastPence 50 500 330 = 83 := by decide +kernel
theorem check065 : assess full .premises .ruledOut ⟨.established, .established, some 500, some 100⟩ 330 (.alone 82) = .below 83 := by decide +kernel
theorem check066 : assess full .occasional .ruledOut ⟨.established, .established, some 500, some 100⟩ 330 (.singlePrice 83) = .meets 83 := by decide +kernel
theorem check067 : leastPence 50 1234 101 = 63 := by decide +kernel
theorem check068 : assess full .premises .ruledOut ⟨.established, .established, some 1234, some 100⟩ 101 (.alone 62) = .below 63 := by decide +kernel
theorem check069 : assess full .occasional .ruledOut ⟨.established, .established, some 1234, some 100⟩ 101 (.singlePrice 63) = .meets 63 := by decide +kernel
theorem check070 : leastPence 65 4000 700 = 1820 := by decide +kernel
theorem check071 : assess increased .premises .ruledOut ⟨.established, .established, some 4000, some 100⟩ 700 (.alone 1819) = .below 1820 := by decide +kernel
theorem check072 : assess increased .occasional .ruledOut ⟨.established, .established, some 4000, some 100⟩ 700 (.singlePrice 1820) = .meets 1820 := by decide +kernel
theorem check073 : leastPence 65 1200 750 = 585 := by decide +kernel
theorem check074 : assess increased .premises .ruledOut ⟨.established, .established, some 1200, some 100⟩ 750 (.alone 584) = .below 585 := by decide +kernel
theorem check075 : assess increased .occasional .ruledOut ⟨.established, .established, some 1200, some 100⟩ 750 (.singlePrice 585) = .meets 585 := by decide +kernel
theorem check076 : leastPence 65 1250 750 = 610 := by decide +kernel
theorem check077 : assess increased .premises .ruledOut ⟨.established, .established, some 1250, some 100⟩ 750 (.alone 609) = .below 610 := by decide +kernel
theorem check078 : assess increased .occasional .ruledOut ⟨.established, .established, some 1250, some 100⟩ 750 (.singlePrice 610) = .meets 610 := by decide +kernel
theorem check079 : leastPence 65 450 440 = 129 := by decide +kernel
theorem check080 : assess increased .premises .ruledOut ⟨.established, .established, some 450, some 100⟩ 440 (.alone 128) = .below 129 := by decide +kernel
theorem check081 : assess increased .occasional .ruledOut ⟨.established, .established, some 450, some 100⟩ 440 (.singlePrice 129) = .meets 129 := by decide +kernel
theorem check082 : leastPence 65 500 330 = 108 := by decide +kernel
theorem check083 : assess increased .premises .ruledOut ⟨.established, .established, some 500, some 100⟩ 330 (.alone 107) = .below 108 := by decide +kernel
theorem check084 : assess increased .occasional .ruledOut ⟨.established, .established, some 500, some 100⟩ 330 (.singlePrice 108) = .meets 108 := by decide +kernel
theorem check085 : leastPence 65 1234 101 = 82 := by decide +kernel
theorem check086 : assess increased .premises .ruledOut ⟨.established, .established, some 1234, some 100⟩ 101 (.alone 81) = .below 82 := by decide +kernel
theorem check087 : assess increased .occasional .ruledOut ⟨.established, .established, some 1234, some 100⟩ 101 (.singlePrice 82) = .meets 82 := by decide +kernel
theorem check088 : assess increased .premises .ruledOut ⟨.established, .ruledOut, some 100, some 1250⟩ 750 (.alone 609) = .below 610 := by decide +kernel
theorem check089 : assess increased .unverified .ruledOut ⟨.established, .ruledOut, some 100, some 1250⟩ 750 (.alone 609) = .unresolved := by decide +kernel
theorem check090 : assess increased .premises .established ⟨.established, .ruledOut, some 100, some 1250⟩ 750 (.alone 609) = .outside := by decide +kernel
theorem check091 : assess increased .premises .ruledOut ⟨.established, .ruledOut, some 100, some 1250⟩ 0 (.alone 609) = .unresolved := by decide +kernel
theorem check092 : assess full .premises .ruledOut ⟨.established, .unverified, some 100, some 1250⟩ 750 (.alone 100) = .unresolved := by decide +kernel
theorem check093 : assess full .premises .ruledOut ⟨.established, .established, none, some 1250⟩ 750 (.alone 100) = .unresolved := by decide +kernel
theorem check094 : assess full .premises .ruledOut ⟨.ruledOut, .unverified, none, some 10001⟩ 750 (.alone 100) = .unresolved := by decide +kernel
theorem check095 : packageTest .established [129, 129] 257 = .below 258 := by decide +kernel
theorem check096 : packageTest .established [129, 129] 258 = .meets 258 := by decide +kernel
theorem check097 : packageTest .unverified [129, 129] 257 = .unresolved := by decide +kernel
theorem check098 : packageTest .ruledOut [129, 129] 257 = .outside := by decide +kernel
theorem check099 : packageTest .established [129] 100 = .outside := by decide +kernel
theorem check100 : whiskyAppeal .proposedRegime2017 = .appealDismissedProportionalityConclusionUpheld := by decide +kernel
theorem check101 : whiskyAppeal .increasedRate2024 = .notDecidedHere := by decide +kernel
theorem check102 : whiskyAppeal .continuation2024 = .notDecidedHere := by decide +kernel
theorem check103 : whiskyAppeal .individualSale = .notDecidedHere := by decide +kernel

end UKLaw.CheckedScottishMinimumPrice2012
