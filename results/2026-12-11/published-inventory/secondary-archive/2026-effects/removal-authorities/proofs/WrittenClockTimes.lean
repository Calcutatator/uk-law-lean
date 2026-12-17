import UKLaw.Interpretation.CommencementClock

open UKLaw UKLaw.Interpretation.CommencementClock

example : secondsAfterStartOfDay .pm 3 15 = some 54900 := by decide +kernel
example : compare (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨54899, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨54900, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 40 = some 38400 := by decide +kernel
example : compare (⟨⟨2026, 5, 5, by decide +kernel⟩, ⟨38399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 5, 5, by decide +kernel⟩, ⟨38400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 25 = some 41100 := by decide +kernel
example : compare (⟨⟨2026, 12, 3, by decide +kernel⟩, ⟨41099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 12, 3, by decide +kernel⟩, ⟨41100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 40 = some 52800 := by decide +kernel
example : compare (⟨⟨2026, 11, 23, by decide +kernel⟩, ⟨52799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 11, 23, by decide +kernel⟩, ⟨52800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 55 = some 53700 := by decide +kernel
example : compare (⟨⟨2026, 10, 23, by decide +kernel⟩, ⟨53699, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 10, 23, by decide +kernel⟩, ⟨53700, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 25 = some 41100 := by decide +kernel
example : compare (⟨⟨2026, 10, 21, by decide +kernel⟩, ⟨41099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 10, 21, by decide +kernel⟩, ⟨41100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 25 = some 41100 := by decide +kernel
example : compare (⟨⟨2026, 10, 15, by decide +kernel⟩, ⟨41099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 10, 15, by decide +kernel⟩, ⟨41100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 18 = some 58680 := by decide +kernel
example : compare (⟨⟨2026, 10, 21, by decide +kernel⟩, ⟨58679, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 10, 21, by decide +kernel⟩, ⟨58680, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 25 = some 48300 := by decide +kernel
example : compare (⟨⟨2026, 9, 30, by decide +kernel⟩, ⟨48299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 30, by decide +kernel⟩, ⟨48300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 15 = some 44100 := by decide +kernel
example : compare (⟨⟨2026, 9, 24, by decide +kernel⟩, ⟨44099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 24, by decide +kernel⟩, ⟨44100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 5 = some 39900 := by decide +kernel
example : compare (⟨⟨2026, 9, 17, by decide +kernel⟩, ⟨39899, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 17, by decide +kernel⟩, ⟨39900, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 20 = some 55200 := by decide +kernel
example : compare (⟨⟨2026, 9, 9, by decide +kernel⟩, ⟨55199, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 9, by decide +kernel⟩, ⟨55200, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 45 = some 49500 := by decide +kernel
example : compare (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨49499, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨49500, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 12 = some 51120 := by decide +kernel
example : compare (⟨⟨2026, 8, 24, by decide +kernel⟩, ⟨51119, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 24, by decide +kernel⟩, ⟨51120, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 50 = some 57000 := by decide +kernel
example : compare (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨56999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨57000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 37 = some 52620 := by decide +kernel
example : compare (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨52619, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨52620, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 25 = some 51900 := by decide +kernel
example : compare (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨51899, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨51900, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 50 = some 53400 := by decide +kernel
example : compare (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨53399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨53400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 45 = some 49500 := by decide +kernel
example : compare (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨49499, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨49500, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 39 = some 49140 := by decide +kernel
example : compare (⟨⟨2026, 8, 15, by decide +kernel⟩, ⟨49139, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 15, by decide +kernel⟩, ⟨49140, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 40 = some 56400 := by decide +kernel
example : compare (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨56399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨56400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 58 = some 53880 := by decide +kernel
example : compare (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨53879, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨53880, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 25 = some 55500 := by decide +kernel
example : compare (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨55499, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 1, by decide +kernel⟩, ⟨55500, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 5 = some 54300 := by decide +kernel
example : compare (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨54299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 9, 3, by decide +kernel⟩, ⟨54300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 7 30 = some 70200 := by decide +kernel
example : compare (⟨⟨2026, 8, 13, by decide +kernel⟩, ⟨70199, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 13, by decide +kernel⟩, ⟨70200, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 25 = some 44700 := by decide +kernel
example : compare (⟨⟨2026, 8, 10, by decide +kernel⟩, ⟨44699, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 10, by decide +kernel⟩, ⟨44700, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 20 = some 44400 := by decide +kernel
example : compare (⟨⟨2026, 8, 10, by decide +kernel⟩, ⟨44399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 10, by decide +kernel⟩, ⟨44400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 37 = some 56220 := by decide +kernel
example : compare (⟨⟨2026, 8, 14, by decide +kernel⟩, ⟨56219, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 14, by decide +kernel⟩, ⟨56220, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 15 = some 58500 := by decide +kernel
example : compare (⟨⟨2026, 7, 30, by decide +kernel⟩, ⟨58499, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 30, by decide +kernel⟩, ⟨58500, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 0 = some 54000 := by decide +kernel
example : compare (⟨⟨2026, 7, 30, by decide +kernel⟩, ⟨53999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 30, by decide +kernel⟩, ⟨54000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 40 = some 52800 := by decide +kernel
example : compare (⟨⟨2026, 8, 7, by decide +kernel⟩, ⟨52799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 7, by decide +kernel⟩, ⟨52800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 5 20 = some 62400 := by decide +kernel
example : compare (⟨⟨2026, 7, 27, by decide +kernel⟩, ⟨62399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 27, by decide +kernel⟩, ⟨62400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 30 = some 48600 := by decide +kernel
example : compare (⟨⟨2026, 7, 27, by decide +kernel⟩, ⟨48599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 27, by decide +kernel⟩, ⟨48600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 30 = some 41400 := by decide +kernel
example : compare (⟨⟨2026, 7, 23, by decide +kernel⟩, ⟨41399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 23, by decide +kernel⟩, ⟨41400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 55 = some 57300 := by decide +kernel
example : compare (⟨⟨2026, 8, 3, by decide +kernel⟩, ⟨57299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 8, 3, by decide +kernel⟩, ⟨57300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 25 = some 51900 := by decide +kernel
example : compare (⟨⟨2026, 7, 14, by decide +kernel⟩, ⟨51899, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 14, by decide +kernel⟩, ⟨51900, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 1 40 = some 49200 := by decide +kernel
example : compare (⟨⟨2026, 7, 22, by decide +kernel⟩, ⟨49199, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 22, by decide +kernel⟩, ⟨49200, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 30 = some 37800 := by decide +kernel
example : compare (⟨⟨2026, 7, 22, by decide +kernel⟩, ⟨37799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 22, by decide +kernel⟩, ⟨37800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 40 = some 38400 := by decide +kernel
example : compare (⟨⟨2026, 7, 10, by decide +kernel⟩, ⟨38399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 10, by decide +kernel⟩, ⟨38400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 20 = some 55200 := by decide +kernel
example : compare (⟨⟨2026, 7, 2, by decide +kernel⟩, ⟨55199, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 7, 2, by decide +kernel⟩, ⟨55200, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 10 20 = some 80400 := by decide +kernel
example : compare (⟨⟨2026, 6, 30, by decide +kernel⟩, ⟨80399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 6, 30, by decide +kernel⟩, ⟨80400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 30 = some 55800 := by decide +kernel
example : compare (⟨⟨2026, 6, 20, by decide +kernel⟩, ⟨55799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 6, 20, by decide +kernel⟩, ⟨55800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 15 = some 44100 := by decide +kernel
example : compare (⟨⟨2026, 6, 16, by decide +kernel⟩, ⟨44099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 6, 16, by decide +kernel⟩, ⟨44100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 20 = some 58800 := by decide +kernel
example : compare (⟨⟨2026, 6, 11, by decide +kernel⟩, ⟨58799, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 6, 11, by decide +kernel⟩, ⟨58800, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 0 = some 54000 := by decide +kernel
example : compare (⟨⟨2026, 6, 4, by decide +kernel⟩, ⟨53999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 6, 4, by decide +kernel⟩, ⟨54000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 20 = some 37200 := by decide +kernel
example : compare (⟨⟨2026, 6, 15, by decide +kernel⟩, ⟨37199, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 6, 15, by decide +kernel⟩, ⟨37200, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 0 = some 36000 := by decide +kernel
example : compare (⟨⟨2026, 5, 15, by decide +kernel⟩, ⟨35999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 5, 15, by decide +kernel⟩, ⟨36000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 11 = some 58260 := by decide +kernel
example : compare (⟨⟨2026, 4, 2, by decide +kernel⟩, ⟨58259, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 4, 2, by decide +kernel⟩, ⟨58260, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 11 = some 58260 := by decide +kernel
example : compare (⟨⟨2026, 4, 2, by decide +kernel⟩, ⟨58259, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 4, 2, by decide +kernel⟩, ⟨58260, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 15 = some 44100 := by decide +kernel
example : compare (⟨⟨2026, 3, 26, by decide +kernel⟩, ⟨44099, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 3, 26, by decide +kernel⟩, ⟨44100, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 45 = some 38700 := by decide +kernel
example : compare (⟨⟨2026, 3, 11, by decide +kernel⟩, ⟨38699, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 3, 11, by decide +kernel⟩, ⟨38700, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 40 = some 38400 := by decide +kernel
example : compare (⟨⟨2026, 3, 6, by decide +kernel⟩, ⟨38399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 3, 6, by decide +kernel⟩, ⟨38400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 11 45 = some 42300 := by decide +kernel
example : compare (⟨⟨2026, 2, 26, by decide +kernel⟩, ⟨42299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 2, 26, by decide +kernel⟩, ⟨42300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 0 = some 57600 := by decide +kernel
example : compare (⟨⟨2026, 4, 15, by decide +kernel⟩, ⟨57599, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 4, 15, by decide +kernel⟩, ⟨57600, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 2 15 = some 51300 := by decide +kernel
example : compare (⟨⟨2026, 2, 10, by decide +kernel⟩, ⟨51299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 2, 10, by decide +kernel⟩, ⟨51300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 12 58 = some 46680 := by decide +kernel
example : compare (⟨⟨2026, 2, 9, by decide +kernel⟩, ⟨46679, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 2, 9, by decide +kernel⟩, ⟨46680, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .am 10 50 = some 39000 := by decide +kernel
example : compare (⟨⟨2026, 2, 11, by decide +kernel⟩, ⟨38999, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 2, 11, by decide +kernel⟩, ⟨39000, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 3 55 = some 57300 := by decide +kernel
example : compare (⟨⟨2026, 1, 27, by decide +kernel⟩, ⟨57299, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 1, 27, by decide +kernel⟩, ⟨57300, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 5 20 = some 62400 := by decide +kernel
example : compare (⟨⟨2026, 1, 20, by decide +kernel⟩, ⟨62399, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 1, 20, by decide +kernel⟩, ⟨62400, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
example : secondsAfterStartOfDay .pm 4 33 = some 59580 := by decide +kernel
example : compare (⟨⟨2026, 1, 16, by decide +kernel⟩, ⟨59579, by decide +kernel⟩⟩ : CivilInstant) (⟨⟨2026, 1, 16, by decide +kernel⟩, ⟨59580, by decide +kernel⟩⟩ : CivilInstant) = .lt := by decide +kernel
