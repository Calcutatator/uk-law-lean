import UKLaw.Legislation.PoliceRepetition2011
open UKLaw.Legislation.PoliceRepetition2011

example : firstStart 0 = none := by decide +kernel
example : firstStart 13 = none := by decide +kernel
example : firstStart 1 = some ⟨2011, 12, 15, by decide +kernel⟩ := by decide +kernel
example : firstStart 2 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 3 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 4 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 5 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 6 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 7 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 8 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 9 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 10 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 11 = some ⟨2012, 1, 16, by decide +kernel⟩ := by decide +kernel
example : firstStart 12 = some ⟨2011, 12, 15, by decide +kernel⟩ := by decide +kernel
example : november = ⟨2012, 11, 22, by decide +kernel⟩ := by decide +kernel
example : section50Reached (december.addDays (-1)) = false := by decide +kernel
example : section50Reached december = true := by decide +kernel
example : section42 december (some november) = .beforeJanuaryAppointment := by decide +kernel
example : section42 (january.addDays (-1)) (some november) = .beforeJanuaryAppointment := by decide +kernel
example : section42 january (some november) = .priorTextWithArticle9Modifications := by decide +kernel
example : section42 (november.addDays (-1)) (some november) = .priorTextWithArticle9Modifications := by decide +kernel
example : section42 november (some november) = .article9Ended := by decide +kernel
example : section42 january none = .missingSection1Evidence := by decide +kernel
