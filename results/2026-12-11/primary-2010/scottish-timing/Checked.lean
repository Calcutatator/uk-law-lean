import UKLaw.Interpretation.ScottishTiming2010

open UKLaw UKLaw.Interpretation UKLaw.Interpretation.PrimaryInventory
open UKLaw.Interpretation.ScottishTiming2010 UKLaw.Interpretation.PrimaryCommencement
set_option maxHeartbeats 0
set_option maxRecDepth 8192

example : SourceDates.scottishInterpretationAssent = ⟨2010, 6, 3, by decide +kernel⟩ := by decide +kernel
example : Scope.scotlandCutover.day = ⟨2010, 6, 4, by decide +kernel⟩ := by decide +kernel
example : regime false SourceDates.scottishInterpretationAssent = .savedOrder := by decide +kernel
example : regime false Scope.scotlandCutover.day = .reformPartOne := by decide +kernel

-- asp/2010/1
example : regime false ⟨2010, 1, 5, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/1" true (.day ⟨2010, 1, 5, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/35/1
example : readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 1, 5, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2010, 1, 5, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 1, 5, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 1, 5, by decide +kernel⟩) := by decide +kernel
-- section/35/2
example : readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2010, 1, 5, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 37 0 0 [1, 2] [⟨1, 0, 1, 2⟩, ⟨2, 0, 1, 1⟩, ⟨3, 0, 28, 2⟩, ⟨31, 0, 5, 1⟩, ⟨36, 0, 1, 2⟩, ⟨37, 0, 1, 1⟩] = true := by decide +kernel

-- asp/2010/2
example : regime false ⟨2010, 1, 5, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/2" true (.day ⟨2010, 1, 5, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/22/1
example : readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 1, 6, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2010, 1, 5, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 1, 6, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 1, 6, by decide +kernel⟩) := by decide +kernel
-- section/22/2
example : readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2010, 1, 5, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 22 0 0 [1, 2] [⟨1, 0, 18, 2⟩, ⟨19, 0, 4, 1⟩] = true := by decide +kernel

-- asp/2010/3
example : regime false ⟨2010, 3, 3, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/3" true (.day ⟨2010, 3, 3, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/43/2
example : readClause .scottishParliamentAct ⟨2010, 3, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 3, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2010, 3, 3, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 3, 3, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 3, 3, by decide +kernel⟩) := by decide +kernel
-- section/43/3
example : readClause .scottishParliamentAct ⟨2010, 3, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2010, 3, 3, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 43 0 0 [1, 2] [⟨1, 0, 39, 2⟩, ⟨40, 0, 4, 1⟩] = true := by decide +kernel

-- asp/2010/4
example : regime false ⟨2010, 3, 10, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/4" true (.day ⟨2010, 3, 10, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2010, 3, 10, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2010, 3, 10, by decide +kernel⟩) := by decide +kernel
example : complete 10 0 0 [0] [⟨1, 0, 10, 0⟩] = true := by decide +kernel

-- asp/2010/5
example : regime false ⟨2010, 3, 10, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/5" true (.day ⟨2010, 3, 10, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2010, 3, 10, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2010, 3, 10, by decide +kernel⟩) := by decide +kernel
-- section/168/1
example : readClause .scottishParliamentAct ⟨2010, 3, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2010, 3, 10, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 168 0 0 [0, 1] [⟨1, 0, 2, 0⟩, ⟨3, 0, 16, 1⟩, ⟨19, 0, 1, 0⟩, ⟨20, 0, 44, 1⟩, ⟨64, 0, 3, 0⟩, ⟨67, 0, 39, 1⟩, ⟨106, 0, 1, 0⟩, ⟨107, 0, 26, 1⟩, ⟨133, 0, 1, 0⟩, ⟨134, 0, 23, 1⟩, ⟨157, 0, 1, 0⟩, ⟨158, 0, 7, 1⟩, ⟨165, 0, 2, 0⟩, ⟨167, 0, 1, 1⟩, ⟨168, 0, 1, 0⟩] = true := by decide +kernel

-- asp/2010/6
example : regime false ⟨2010, 3, 18, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/6" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/17/2
example : readClause .scottishParliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 18, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2010, 3, 18, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 3, 18, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 3, 18, by decide +kernel⟩) := by decide +kernel
-- section/17/3
example : readClause .scottishParliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2010, 3, 18, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 17 0 0 [1, 2] [⟨1, 0, 13, 2⟩, ⟨14, 0, 4, 1⟩] = true := by decide +kernel

-- asp/2010/7
example : regime false ⟨2010, 4, 9, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/7" true (.day ⟨2010, 4, 9, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/4/2
example : readClause .scottishParliamentAct ⟨2010, 4, 9, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2010, 6, 9, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2010, 4, 9, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 6, 9, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 6, 9, by decide +kernel⟩) := by decide +kernel
example : complete 4 0 0 [1] [⟨1, 0, 4, 1⟩] = true := by decide +kernel

-- asp/2010/8
example : regime false ⟨2010, 4, 28, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/8" true (.day ⟨2010, 4, 28, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/134/2
example : readClause .scottishParliamentAct ⟨2010, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 28, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2010, 4, 28, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 4, 28, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 4, 28, by decide +kernel⟩) := by decide +kernel
-- section/134/7
example : readClause .scottishParliamentAct ⟨2010, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2010, 4, 28, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 134 0 0 [1, 2] [⟨1, 0, 102, 2⟩, ⟨103, 0, 1, 1⟩, ⟨104, 0, 5, 2⟩, ⟨109, 0, 1, 1⟩, ⟨110, 0, 22, 2⟩, ⟨132, 0, 3, 1⟩] = true := by decide +kernel

-- asp/2010/9
example : regime false ⟨2010, 5, 26, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2010/9" true (.day ⟨2010, 5, 26, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2010, 5, 26, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2010, 5, 26, by decide +kernel⟩) := by decide +kernel
-- section/18/2
example : readClause .scottishParliamentAct ⟨2010, 5, 26, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 9 0) .unconditional = .dated .commencement ⟨2011, 2, 26, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2010, 5, 26, by decide +kernel⟩ .ruledOut (.specified ⟨2011, 2, 26, by decide +kernel⟩) = .established (.beginningOfDay ⟨2011, 2, 26, by decide +kernel⟩) := by decide +kernel
example : complete 18 0 0 [0, 1] [⟨1, 0, 17, 1⟩, ⟨18, 0, 1, 0⟩] = true := by decide +kernel

-- asp/2010/10
example : regime true ⟨2010, 6, 3, by decide +kernel⟩ = .reformActItself := by decide +kernel
example : registeredRoute "asp/2010/10" true (.day ⟨2010, 6, 3, by decide +kernel⟩) .unverified = .established (Regime.reformActItself.route) := by decide +kernel
-- section/58/2
example : readClause .scottishParliamentAct ⟨2010, 6, 3, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 6, 4, by decide +kernel⟩ := by decide +kernel
example : start .reformActItself ⟨2010, 6, 3, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 6, 4, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 6, 4, by decide +kernel⟩) := by decide +kernel
-- section/58/3
example : readClause .scottishParliamentAct ⟨2010, 6, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .reformActItself ⟨2010, 6, 3, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 58 55 5 [1, 2] [⟨1, 0, 26, 1⟩, ⟨27, 0, 11, 2⟩, ⟨38, 0, 10, 1⟩, ⟨48, 0, 7, 2⟩, ⟨55, 1, 2, 1⟩, ⟨55, 3, 1, 2⟩, ⟨55, 4, 2, 1⟩, ⟨56, 0, 3, 1⟩] = true := by decide +kernel

-- asp/2010/11
example : regime false ⟨2010, 7, 19, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/11" true (.day ⟨2010, 7, 19, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
-- section/31/2
example : readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 7, 19, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 7, 19, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 7, 19, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 7, 19, by decide +kernel⟩) := by decide +kernel
-- section/31/3
example : readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 8, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 8, 1, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 7, 19, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 8, 1, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 8, 1, by decide +kernel⟩) := by decide +kernel
-- section/31/4
example : readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 7, 19, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 10, 1, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 10, 1, by decide +kernel⟩) := by decide +kernel
-- section/31/5
example : readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2011, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 7, 19, by decide +kernel⟩ .ruledOut (.specified ⟨2011, 4, 1, by decide +kernel⟩) = .established (.beginningOfDay ⟨2011, 4, 1, by decide +kernel⟩) := by decide +kernel
example : complete 31 31 6 [1, 2, 3, 4] [⟨1, 0, 29, 4⟩, ⟨30, 0, 1, 1⟩, ⟨31, 1, 5, 1⟩, ⟨31, 6, 1, 4⟩] = true := by decide +kernel

-- asp/2010/12
example : regime false ⟨2010, 7, 27, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/12" true (.day ⟨2010, 7, 27, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
example : start .reformPartOne ⟨2010, 7, 27, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2010, 7, 28, by decide +kernel⟩) := by decide +kernel
-- section/5/2
example : readClause .scottishParliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2010, 9, 27, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 7, 27, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 9, 27, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 9, 27, by decide +kernel⟩) := by decide +kernel
example : complete 5 0 0 [0, 1] [⟨1, 0, 4, 1⟩, ⟨5, 0, 1, 0⟩] = true := by decide +kernel

-- asp/2010/13
example : regime false ⟨2010, 8, 6, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/13" true (.day ⟨2010, 8, 6, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
example : start .reformPartOne ⟨2010, 8, 6, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2010, 8, 7, by decide +kernel⟩) := by decide +kernel
-- section/206/1
example : readClause .scottishParliamentAct ⟨2010, 8, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .reformPartOne ⟨2010, 8, 6, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 206 0 0 [0, 1] [⟨1, 0, 200, 1⟩, ⟨201, 0, 2, 0⟩, ⟨203, 0, 1, 1⟩, ⟨204, 0, 3, 0⟩] = true := by decide +kernel

-- asp/2010/14
example : regime false ⟨2010, 8, 6, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/14" true (.day ⟨2010, 8, 6, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
example : start .reformPartOne ⟨2010, 8, 6, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2010, 8, 7, by decide +kernel⟩) := by decide +kernel
-- section/57/2
example : readClause .scottishParliamentAct ⟨2010, 8, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .reformPartOne ⟨2010, 8, 6, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 57 0 0 [0, 1] [⟨1, 0, 52, 1⟩, ⟨53, 0, 2, 0⟩, ⟨55, 0, 2, 1⟩, ⟨57, 0, 1, 0⟩] = true := by decide +kernel

-- asp/2010/15
example : regime false ⟨2010, 10, 29, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/15" true (.day ⟨2010, 10, 29, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
-- section/9
example : readClause .scottishParliamentAct ⟨2010, 10, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 10, 30, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 10, 29, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 10, 30, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 10, 30, by decide +kernel⟩) := by decide +kernel
example : complete 10 0 0 [1] [⟨1, 0, 10, 1⟩] = true := by decide +kernel

-- asp/2010/16
example : regime false ⟨2010, 11, 9, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/16" true (.day ⟨2010, 11, 9, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
-- section/150/1
example : readClause .scottishParliamentAct ⟨2010, 11, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 11, 10, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 11, 9, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 11, 10, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 11, 10, by decide +kernel⟩) := by decide +kernel
-- section/150/2
example : readClause .scottishParliamentAct ⟨2010, 11, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .reformPartOne ⟨2010, 11, 9, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 150 0 0 [1, 2] [⟨1, 0, 145, 2⟩, ⟨146, 0, 5, 1⟩] = true := by decide +kernel

-- asp/2010/17
example : regime false ⟨2010, 12, 9, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/17" true (.day ⟨2010, 12, 9, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
-- section/166/1
example : readClause .scottishParliamentAct ⟨2010, 12, 9, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 9, by decide +kernel⟩ := by decide +kernel
example : start .reformPartOne ⟨2010, 12, 9, by decide +kernel⟩ .ruledOut (.specified ⟨2010, 12, 9, by decide +kernel⟩) = .established (.beginningOfDay ⟨2010, 12, 9, by decide +kernel⟩) := by decide +kernel
-- section/166/2
example : readClause .scottishParliamentAct ⟨2010, 12, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .reformPartOne ⟨2010, 12, 9, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 167 0 0 [1, 2] [⟨1, 0, 160, 2⟩, ⟨161, 0, 1, 1⟩, ⟨162, 0, 1, 2⟩, ⟨163, 0, 1, 1⟩, ⟨164, 0, 1, 2⟩, ⟨165, 0, 3, 1⟩] = true := by decide +kernel

-- asp/2010/18
example : regime false ⟨2010, 12, 15, by decide +kernel⟩ = .reformPartOne := by decide +kernel
example : registeredRoute "asp/2010/18" true (.day ⟨2010, 12, 15, by decide +kernel⟩) .unverified = .established (Regime.reformPartOne.route) := by decide +kernel
example : start .reformPartOne ⟨2010, 12, 15, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
-- section/18/1
example : readClause .scottishParliamentAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .reformPartOne ⟨2010, 12, 15, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : complete 18 0 0 [0, 1] [⟨1, 0, 16, 1⟩, ⟨17, 0, 2, 0⟩] = true := by decide +kernel
example : firstPermittedMaking ⟨2010, 4, 28, by decide +kernel⟩ = ⟨2011, 4, 28, by decide +kernel⟩ := by decide +kernel
example : satisfiesMakingLimit ⟨2010, 4, 28, by decide +kernel⟩ .established (some ⟨2011, 4, 27, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : satisfiesMakingLimit ⟨2010, 4, 28, by decide +kernel⟩ .established (some ⟨2011, 4, 28, by decide +kernel⟩) = .established := by decide +kernel
example : insertionDate .established = .established ⟨2010, 8, 1, by decide +kernel⟩ := by decide +kernel
example : insertionDate .ruledOut = .established ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : insertionDate .unverified = .needsEvidence .subjectMatter := by decide +kernel
example : complete 2 0 0 [0, 1] [⟨1, 0, 1, 0⟩, ⟨1, 0, 1, 1⟩] = false := by decide +kernel
example : complete 1 1 2 [1] [⟨1, 0, 1, 1⟩] = false := by decide +kernel
