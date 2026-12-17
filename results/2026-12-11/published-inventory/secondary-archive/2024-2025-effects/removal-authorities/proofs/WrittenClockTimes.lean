import UKLaw.Interpretation.CommencementClock

open UKLaw UKLaw.Interpretation.CommencementClock

example : secondsAfterStartOfDay .pm 2 0 = some 50400 := by decide +kernel
example : compare (⟨⟨2025, 12, 1, by decide +kernel⟩, ⟨50399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 12, 1, by decide +kernel⟩, ⟨50400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 23 = some 51780 := by decide +kernel
example : compare (⟨⟨2025, 11, 3, by decide +kernel⟩, ⟨51779, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 11, 3, by decide +kernel⟩, ⟨51780, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 53 = some 57180 := by decide +kernel
example : compare (⟨⟨2025, 7, 23, by decide +kernel⟩, ⟨57179, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 23, by decide +kernel⟩, ⟨57180, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 0 = some 46800 := by decide +kernel
example : compare (⟨⟨2025, 6, 18, by decide +kernel⟩, ⟨46799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 6, 18, by decide +kernel⟩, ⟨46800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 30 = some 37800 := by decide +kernel
example : compare (⟨⟨2025, 6, 16, by decide +kernel⟩, ⟨37799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 6, 16, by decide +kernel⟩, ⟨37800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 30 = some 48600 := by decide +kernel
example : compare (⟨⟨2025, 5, 1, by decide +kernel⟩, ⟨48599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 5, 1, by decide +kernel⟩, ⟨48600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 0 = some 57600 := by decide +kernel
example : compare (⟨⟨2026, 1, 16, by decide +kernel⟩, ⟨57599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 1, 16, by decide +kernel⟩, ⟨57600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 0 = some 54000 := by decide +kernel
example : compare (⟨⟨2026, 1, 9, by decide +kernel⟩, ⟨53999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 1, 9, by decide +kernel⟩, ⟨54000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 0 = some 36000 := by decide +kernel
example : compare (⟨⟨2026, 1, 13, by decide +kernel⟩, ⟨35999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 1, 13, by decide +kernel⟩, ⟨36000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 0 = some 39600 := by decide +kernel
example : compare (⟨⟨2026, 1, 13, by decide +kernel⟩, ⟨39599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 1, 13, by decide +kernel⟩, ⟨39600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 0 = some 54000 := by decide +kernel
example : compare (⟨⟨2025, 11, 10, by decide +kernel⟩, ⟨53999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 11, 10, by decide +kernel⟩, ⟨54000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 0 = some 39600 := by decide +kernel
example : compare (⟨⟨2025, 10, 14, by decide +kernel⟩, ⟨39599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 10, 14, by decide +kernel⟩, ⟨39600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 0 = some 39600 := by decide +kernel
example : compare (⟨⟨2025, 10, 8, by decide +kernel⟩, ⟨39599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 10, 8, by decide +kernel⟩, ⟨39600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 0 = some 50400 := by decide +kernel
example : compare (⟨⟨2025, 9, 26, by decide +kernel⟩, ⟨50399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 9, 26, by decide +kernel⟩, ⟨50400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 25 = some 55500 := by decide +kernel
example : compare (⟨⟨2025, 9, 24, by decide +kernel⟩, ⟨55499, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 9, 24, by decide +kernel⟩, ⟨55500, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 14 = some 51240 := by decide +kernel
example : compare (⟨⟨2025, 8, 12, by decide +kernel⟩, ⟨51239, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 8, 12, by decide +kernel⟩, ⟨51240, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 0 = some 39600 := by decide +kernel
example : compare (⟨⟨2025, 9, 19, by decide +kernel⟩, ⟨39599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 9, 19, by decide +kernel⟩, ⟨39600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 26 = some 59160 := by decide +kernel
example : compare (⟨⟨2025, 8, 8, by decide +kernel⟩, ⟨59159, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 8, 8, by decide +kernel⟩, ⟨59160, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 50 = some 53400 := by decide +kernel
example : compare (⟨⟨2025, 12, 10, by decide +kernel⟩, ⟨53399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 12, 10, by decide +kernel⟩, ⟨53400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 50 = some 53400 := by decide +kernel
example : compare (⟨⟨2025, 12, 10, by decide +kernel⟩, ⟨53399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 12, 10, by decide +kernel⟩, ⟨53400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 10 30 = some 81000 := by decide +kernel
example : compare (⟨⟨2025, 7, 17, by decide +kernel⟩, ⟨80999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 17, by decide +kernel⟩, ⟨81000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 50 = some 53400 := by decide +kernel
example : compare (⟨⟨2025, 12, 10, by decide +kernel⟩, ⟨53399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 12, 10, by decide +kernel⟩, ⟨53400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 10 30 = some 81000 := by decide +kernel
example : compare (⟨⟨2025, 7, 17, by decide +kernel⟩, ⟨80999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 17, by decide +kernel⟩, ⟨81000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 0 = some 50400 := by decide +kernel
example : compare (⟨⟨2025, 7, 23, by decide +kernel⟩, ⟨50399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 23, by decide +kernel⟩, ⟨50400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 0 = some 57600 := by decide +kernel
example : compare (⟨⟨2025, 7, 22, by decide +kernel⟩, ⟨57599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 22, by decide +kernel⟩, ⟨57600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 6 0 = some 64800 := by decide +kernel
example : compare (⟨⟨2025, 7, 17, by decide +kernel⟩, ⟨64799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 17, by decide +kernel⟩, ⟨64800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 50 = some 60600 := by decide +kernel
example : compare (⟨⟨2025, 7, 11, by decide +kernel⟩, ⟨60599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 11, by decide +kernel⟩, ⟨60600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 10 = some 51000 := by decide +kernel
example : compare (⟨⟨2025, 7, 10, by decide +kernel⟩, ⟨50999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 10, by decide +kernel⟩, ⟨51000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 20 = some 58800 := by decide +kernel
example : compare (⟨⟨2025, 7, 4, by decide +kernel⟩, ⟨58799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 4, by decide +kernel⟩, ⟨58800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 24 = some 59040 := by decide +kernel
example : compare (⟨⟨2025, 6, 29, by decide +kernel⟩, ⟨59039, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 6, 29, by decide +kernel⟩, ⟨59040, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 0 = some 50400 := by decide +kernel
example : compare (⟨⟨2025, 7, 2, by decide +kernel⟩, ⟨50399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 7, 2, by decide +kernel⟩, ⟨50400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 20 = some 58800 := by decide +kernel
example : compare (⟨⟨2025, 6, 30, by decide +kernel⟩, ⟨58799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 6, 30, by decide +kernel⟩, ⟨58800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 30 = some 48600 := by decide +kernel
example : compare (⟨⟨2025, 6, 23, by decide +kernel⟩, ⟨48599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 6, 23, by decide +kernel⟩, ⟨48600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 35 = some 45300 := by decide +kernel
example : compare (⟨⟨2025, 6, 16, by decide +kernel⟩, ⟨45299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 6, 16, by decide +kernel⟩, ⟨45300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 50 = some 49800 := by decide +kernel
example : compare (⟨⟨2025, 5, 29, by decide +kernel⟩, ⟨49799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 5, 29, by decide +kernel⟩, ⟨49800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 0 = some 39600 := by decide +kernel
example : compare (⟨⟨2025, 6, 16, by decide +kernel⟩, ⟨39599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 6, 16, by decide +kernel⟩, ⟨39600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 30 = some 59400 := by decide +kernel
example : compare (⟨⟨2025, 5, 19, by decide +kernel⟩, ⟨59399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 5, 19, by decide +kernel⟩, ⟨59400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 10 = some 47400 := by decide +kernel
example : compare (⟨⟨2025, 4, 9, by decide +kernel⟩, ⟨47399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 4, 9, by decide +kernel⟩, ⟨47400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 40 = some 42000 := by decide +kernel
example : compare (⟨⟨2025, 3, 27, by decide +kernel⟩, ⟨41999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 3, 27, by decide +kernel⟩, ⟨42000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 6 20 = some 66000 := by decide +kernel
example : compare (⟨⟨2025, 3, 2, by decide +kernel⟩, ⟨65999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 3, 2, by decide +kernel⟩, ⟨66000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 15 = some 44100 := by decide +kernel
example : compare (⟨⟨2025, 1, 27, by decide +kernel⟩, ⟨44099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 1, 27, by decide +kernel⟩, ⟨44100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 30 = some 41400 := by decide +kernel
example : compare (⟨⟨2025, 2, 19, by decide +kernel⟩, ⟨41399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 2, 19, by decide +kernel⟩, ⟨41400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 5 = some 54300 := by decide +kernel
example : compare (⟨⟨2024, 12, 29, by decide +kernel⟩, ⟨54299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 12, 29, by decide +kernel⟩, ⟨54300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 9 45 = some 35100 := by decide +kernel
example : compare (⟨⟨2024, 12, 27, by decide +kernel⟩, ⟨35099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 12, 27, by decide +kernel⟩, ⟨35100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 9 35 = some 34500 := by decide +kernel
example : compare (⟨⟨2024, 12, 18, by decide +kernel⟩, ⟨34499, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 12, 18, by decide +kernel⟩, ⟨34500, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 20 = some 40800 := by decide +kernel
example : compare (⟨⟨2024, 12, 11, by decide +kernel⟩, ⟨40799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 12, 11, by decide +kernel⟩, ⟨40800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 15 = some 54900 := by decide +kernel
example : compare (⟨⟨2025, 2, 11, by decide +kernel⟩, ⟨54899, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2025, 2, 11, by decide +kernel⟩, ⟨54900, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 30 = some 48600 := by decide +kernel
example : compare (⟨⟨2024, 12, 6, by decide +kernel⟩, ⟨48599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 12, 6, by decide +kernel⟩, ⟨48600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 5 = some 47100 := by decide +kernel
example : compare (⟨⟨2024, 12, 13, by decide +kernel⟩, ⟨47099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 12, 13, by decide +kernel⟩, ⟨47100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 40 = some 52800 := by decide +kernel
example : compare (⟨⟨2024, 11, 26, by decide +kernel⟩, ⟨52799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 11, 26, by decide +kernel⟩, ⟨52800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 9 55 = some 35700 := by decide +kernel
example : compare (⟨⟨2024, 11, 18, by decide +kernel⟩, ⟨35699, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 11, 18, by decide +kernel⟩, ⟨35700, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 9 25 = some 33900 := by decide +kernel
example : compare (⟨⟨2024, 11, 18, by decide +kernel⟩, ⟨33899, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 11, 18, by decide +kernel⟩, ⟨33900, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 55 = some 53700 := by decide +kernel
example : compare (⟨⟨2024, 11, 8, by decide +kernel⟩, ⟨53699, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 11, 8, by decide +kernel⟩, ⟨53700, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 35 = some 38100 := by decide +kernel
example : compare (⟨⟨2024, 11, 12, by decide +kernel⟩, ⟨38099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 11, 12, by decide +kernel⟩, ⟨38100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 30 = some 52200 := by decide +kernel
example : compare (⟨⟨2024, 10, 28, by decide +kernel⟩, ⟨52199, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 10, 28, by decide +kernel⟩, ⟨52200, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 13 = some 58380 := by decide +kernel
example : compare (⟨⟨2024, 10, 14, by decide +kernel⟩, ⟨58379, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 10, 14, by decide +kernel⟩, ⟨58380, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 10 = some 47400 := by decide +kernel
example : compare (⟨⟨2024, 9, 24, by decide +kernel⟩, ⟨47399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 9, 24, by decide +kernel⟩, ⟨47400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 9 45 = some 35100 := by decide +kernel
example : compare (⟨⟨2024, 9, 18, by decide +kernel⟩, ⟨35099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 9, 18, by decide +kernel⟩, ⟨35100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 5 15 = some 62100 := by decide +kernel
example : compare (⟨⟨2024, 8, 20, by decide +kernel⟩, ⟨62099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 8, 20, by decide +kernel⟩, ⟨62100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 29 = some 52140 := by decide +kernel
example : compare (⟨⟨2024, 8, 19, by decide +kernel⟩, ⟨52139, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 8, 19, by decide +kernel⟩, ⟨52140, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 33 = some 52380 := by decide +kernel
example : compare (⟨⟨2024, 8, 19, by decide +kernel⟩, ⟨52379, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 8, 19, by decide +kernel⟩, ⟨52380, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 32 = some 59520 := by decide +kernel
example : compare (⟨⟨2024, 7, 24, by decide +kernel⟩, ⟨59519, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 7, 24, by decide +kernel⟩, ⟨59520, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 35 = some 59700 := by decide +kernel
example : compare (⟨⟨2024, 7, 17, by decide +kernel⟩, ⟨59699, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 7, 17, by decide +kernel⟩, ⟨59700, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 24 = some 37440 := by decide +kernel
example : compare (⟨⟨2024, 7, 1, by decide +kernel⟩, ⟨37439, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 7, 1, by decide +kernel⟩, ⟨37440, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 50 = some 42600 := by decide +kernel
example : compare (⟨⟨2024, 5, 17, by decide +kernel⟩, ⟨42599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 5, 17, by decide +kernel⟩, ⟨42600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 49 = some 42540 := by decide +kernel
example : compare (⟨⟨2024, 5, 17, by decide +kernel⟩, ⟨42539, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 5, 17, by decide +kernel⟩, ⟨42540, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 57 = some 61020 := by decide +kernel
example : compare (⟨⟨2024, 5, 9, by decide +kernel⟩, ⟨61019, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 5, 9, by decide +kernel⟩, ⟨61020, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 5 = some 43500 := by decide +kernel
example : compare (⟨⟨2024, 3, 1, by decide +kernel⟩, ⟨43499, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2024, 3, 1, by decide +kernel⟩, ⟨43500, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
