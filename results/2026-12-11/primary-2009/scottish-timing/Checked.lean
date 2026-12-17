import UKLaw.Interpretation.ScottishTiming2009

open UKLaw UKLaw.Interpretation UKLaw.Interpretation.PrimaryInventory
open UKLaw.Interpretation.ScottishTiming2010 UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.ScottishTiming2009
set_option maxHeartbeats 0
set_option maxRecDepth 8192

example : SourceDates.scottishInterpretationAssent = ⟨2010, 6, 3, by decide +kernel⟩ := by decide +kernel
example : Scope.scotlandCutover.day = ⟨2010, 6, 4, by decide +kernel⟩ := by decide +kernel
example : regime false SourceDates.scottishInterpretationAssent = .savedOrder := by decide +kernel
example : regime false Scope.scotlandCutover.day = .reformPartOne := by decide +kernel

-- asp/2009/1
example : regime false ⟨2009, 2, 25, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/1" true (.day ⟨2009, 2, 25, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/5/1
example : readClause .scottishParliamentAct ⟨2009, 2, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2009, 2, 25, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 2, 25, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 2, 25, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 2, 25, by decide +kernel⟩) := by decide +kernel
-- section/5/2
example : readClause .scottishParliamentAct ⟨2009, 2, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2009, 2, 25, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 2, 25, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 2, 25, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 2, 25, by decide +kernel⟩) := by decide +kernel
-- section/5/3
example : readClause .scottishParliamentAct ⟨2009, 2, 25, by decide +kernel⟩ .commencement (.statutoryEvent (some ⟨2009, 9, 1, by decide +kernel⟩)) .unconditional = .dated .commencement ⟨2009, 9, 1, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 2, 25, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 9, 1, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 9, 1, by decide +kernel⟩) := by decide +kernel
example : verifies 1 6 [1, 2, 3, 4] [⟨1, 1, 1, 4⟩, ⟨1, 2, 1, 3⟩, ⟨1, 3, 1, 4⟩, ⟨2, 0, 1, 3⟩, ⟨3, 0, 1, 2⟩, ⟨4, 0, 3, 1⟩] = true := by decide +kernel
example : directions 1 = [] := by decide +kernel

-- asp/2009/2
example : regime false ⟨2009, 3, 10, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/2" true (.day ⟨2009, 3, 10, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2009, 3, 10, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2009, 3, 10, by decide +kernel⟩) := by decide +kernel
example : verifies 2 10 [0] [⟨1, 0, 10, 0⟩] = true := by decide +kernel
example : directions 2 = [] := by decide +kernel

-- asp/2009/3
example : regime false ⟨2009, 4, 1, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/3" true (.day ⟨2009, 4, 1, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2009, 4, 1, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2009, 4, 1, by decide +kernel⟩) := by decide +kernel
-- section/15/2
example : readClause .scottishParliamentAct ⟨2009, 4, 1, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 6 0) .unconditional = .dated .commencement ⟨2009, 10, 1, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 4, 1, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 10, 1, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 10, 1, by decide +kernel⟩) := by decide +kernel
example : verifies 3 15 [0, 1] [⟨1, 0, 14, 1⟩, ⟨15, 0, 1, 0⟩] = true := by decide +kernel
example : directions 3 = [] := by decide +kernel

-- asp/2009/4
example : regime false ⟨2009, 4, 17, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/4" true (.day ⟨2009, 4, 17, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2009, 4, 17, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2009, 4, 17, by decide +kernel⟩) := by decide +kernel
-- section/4/1
example : readClause .scottishParliamentAct ⟨2009, 4, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 4, 17, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : verifies 4 5 [0, 1] [⟨1, 0, 3, 1⟩, ⟨4, 1, 1, 0⟩, ⟨4, 2, 2, 1⟩, ⟨5, 0, 1, 0⟩] = true := by decide +kernel
example : directions 4 = [(1, 0, .named ⟨2009, 6, 17, by decide +kernel⟩), (2, 0, .named ⟨2009, 6, 17, by decide +kernel⟩), (3, 0, .named ⟨2009, 6, 17, by decide +kernel⟩), (4, 2, .named ⟨2009, 6, 17, by decide +kernel⟩), (4, 3, .named ⟨2009, 6, 17, by decide +kernel⟩)] := by decide +kernel

-- asp/2009/5
example : regime false ⟨2009, 4, 22, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/5" true (.day ⟨2009, 4, 22, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/11/1
example : readClause .scottishParliamentAct ⟨2009, 4, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 4, 22, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
-- section/11/2
example : readClause .scottishParliamentAct ⟨2009, 4, 22, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2009, 4, 22, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 4, 22, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 4, 22, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 4, 22, by decide +kernel⟩) := by decide +kernel
-- section/11/3
example : readClause .scottishParliamentAct ⟨2009, 4, 22, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved := by decide +kernel
-- section/11/4
example : readClause .scottishParliamentAct ⟨2009, 4, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 4, 22, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : verifies 5 12 [1, 2, 3, 4] [⟨1, 0, 3, 1⟩, ⟨4, 0, 2, 2⟩, ⟨6, 1, 2, 2⟩, ⟨6, 3, 2, 3⟩, ⟨7, 0, 1, 2⟩, ⟨8, 0, 1, 4⟩, ⟨9, 0, 4, 2⟩] = true := by decide +kernel
example : directions 5 = [(1, 0, .pilotOnly ⟨2009, 6, 24, by decide +kernel⟩), (2, 0, .pilotOnly ⟨2009, 6, 24, by decide +kernel⟩), (3, 0, .pilotOnly ⟨2009, 6, 24, by decide +kernel⟩), (8, 0, .untraced)] := by decide +kernel

-- asp/2009/6
example : regime false ⟨2009, 6, 16, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/6" true (.day ⟨2009, 6, 16, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2009, 6, 16, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2009, 6, 16, by decide +kernel⟩) := by decide +kernel
-- section/97/1
example : readClause .scottishParliamentAct ⟨2009, 6, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 6, 16, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : verifies 6 97 [0, 1] [⟨1, 0, 2, 1⟩, ⟨3, 0, 4, 0⟩, ⟨7, 0, 48, 1⟩, ⟨55, 0, 1, 0⟩, ⟨56, 0, 15, 1⟩, ⟨71, 0, 1, 0⟩, ⟨72, 0, 22, 1⟩, ⟨94, 0, 2, 0⟩, ⟨96, 0, 1, 1⟩, ⟨97, 0, 1, 0⟩] = true := by decide +kernel
example : directions 6 = [(1, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (2, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (7, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (8, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (9, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (10, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (11, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (12, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (13, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (14, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (15, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (16, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (17, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (18, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (19, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (20, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (21, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (22, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (23, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (24, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (25, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (26, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (27, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (28, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (29, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (30, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (31, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (32, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (33, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (34, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (35, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (36, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (37, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (38, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (39, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (40, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (41, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (42, 0, .untraced), (43, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (44, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (45, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (46, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (47, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (48, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (49, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (50, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (51, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (52, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (53, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (54, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (56, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (57, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (58, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (59, 0, .named ⟨2011, 6, 1, by decide +kernel⟩), (60, 0, .named ⟨2010, 11, 29, by decide +kernel⟩), (61, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (62, 0, .untraced), (63, 0, .untraced), (64, 0, .untraced), (65, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (66, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (67, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (68, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (69, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (70, 0, .named ⟨2010, 12, 24, by decide +kernel⟩), (72, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (73, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (74, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (75, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (76, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (77, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (78, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (79, 0, .staged ⟨2009, 11, 26, by decide +kernel⟩ ⟨2011, 6, 1, by decide +kernel⟩), (80, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (81, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (82, 0, .staged ⟨2009, 11, 26, by decide +kernel⟩ ⟨2010, 12, 24, by decide +kernel⟩), (83, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (84, 0, .untraced), (85, 0, .untraced), (86, 0, .untraced), (87, 0, .untraced), (88, 0, .untraced), (89, 0, .untraced), (90, 0, .untraced), (91, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (92, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (93, 0, .named ⟨2009, 11, 26, by decide +kernel⟩), (96, 0, .staged ⟨2009, 11, 26, by decide +kernel⟩ ⟨2010, 12, 24, by decide +kernel⟩)] := by decide +kernel

-- asp/2009/7
example : regime false ⟨2009, 6, 25, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/7" true (.day ⟨2009, 6, 25, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/26/2
example : readClause .scottishParliamentAct ⟨2009, 6, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2009, 6, 25, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 6, 25, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 6, 25, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 6, 25, by decide +kernel⟩) := by decide +kernel
-- section/26/3
example : readClause .scottishParliamentAct ⟨2009, 6, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 6, 25, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : verifies 7 26 [1, 2] [⟨1, 0, 23, 2⟩, ⟨24, 0, 3, 1⟩] = true := by decide +kernel
example : directions 7 = [(1, 0, .staged ⟨2010, 4, 2, by decide +kernel⟩ ⟨2010, 11, 14, by decide +kernel⟩), (2, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (3, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (4, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (5, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (6, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (7, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (8, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (9, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (10, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (11, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (12, 0, .named ⟨2010, 4, 2, by decide +kernel⟩), (13, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (14, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (15, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (16, 0, .named ⟨2010, 4, 2, by decide +kernel⟩), (17, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (18, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (19, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (20, 0, .named ⟨2010, 4, 2, by decide +kernel⟩), (21, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (22, 0, .remainder ⟨2010, 11, 14, by decide +kernel⟩), (23, 0, .named ⟨2010, 11, 14, by decide +kernel⟩)] := by decide +kernel

-- asp/2009/8
example : regime false ⟨2009, 7, 8, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/8" true (.day ⟨2009, 7, 8, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2009, 7, 8, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2009, 7, 8, by decide +kernel⟩) := by decide +kernel
-- section/3/1
example : readClause .scottishParliamentAct ⟨2009, 7, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 7, 8, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : verifies 8 3 [0, 1] [⟨1, 0, 2, 1⟩, ⟨3, 0, 1, 0⟩] = true := by decide +kernel
example : directions 8 = [(1, 0, .remainder ⟨2010, 3, 24, by decide +kernel⟩), (2, 0, .remainder ⟨2010, 3, 24, by decide +kernel⟩)] := by decide +kernel

-- asp/2009/9
example : regime false ⟨2009, 7, 14, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/9" true (.day ⟨2009, 7, 14, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2009, 7, 14, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2009, 7, 14, by decide +kernel⟩) := by decide +kernel
-- section/62/2
example : readClause .scottishParliamentAct ⟨2009, 7, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 7, 14, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : verifies 9 62 [0, 1] [⟨1, 1, 3, 1⟩, ⟨1, 4, 1, 0⟩, ⟨2, 0, 15, 1⟩, ⟨17, 1, 2, 1⟩, ⟨17, 3, 1, 0⟩, ⟨18, 0, 40, 1⟩, ⟨58, 0, 3, 0⟩, ⟨61, 0, 1, 1⟩, ⟨62, 0, 1, 0⟩] = true := by decide +kernel
example : directions 9 = [(1, 1, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (1, 2, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (1, 3, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (2, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (3, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (4, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (5, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (6, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (7, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (8, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (9, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (10, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (11, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (12, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (13, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (14, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (15, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (16, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (17, 1, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (17, 2, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (18, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (19, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (20, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (21, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (22, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (23, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (24, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (25, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (26, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (27, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (28, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (29, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (30, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (31, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (32, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (33, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (34, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (35, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (36, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (37, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (38, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (39, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (40, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (41, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (42, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (43, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (44, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (45, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (46, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (47, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (48, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (49, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (50, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (51, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (52, 0, .named ⟨2013, 12, 16, by decide +kernel⟩), (53, 0, .staged ⟨2010, 12, 1, by decide +kernel⟩ ⟨2013, 12, 16, by decide +kernel⟩), (54, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (55, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (56, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (57, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩), (61, 0, .remainder ⟨2010, 12, 1, by decide +kernel⟩)] := by decide +kernel

-- asp/2009/10
example : regime false ⟨2009, 7, 21, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/10" true (.day ⟨2009, 7, 21, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/3/2
example : readClause .scottishParliamentAct ⟨2009, 7, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2009, 7, 21, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 7, 21, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 7, 21, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 7, 21, by decide +kernel⟩) := by decide +kernel
-- section/3/3
example : readClause .scottishParliamentAct ⟨2009, 7, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 7, 21, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
example : verifies 10 3 [1, 2] [⟨1, 0, 2, 2⟩, ⟨3, 0, 1, 1⟩] = true := by decide +kernel
example : directions 10 = [(1, 0, .remainder ⟨2010, 4, 30, by decide +kernel⟩), (2, 0, .remainder ⟨2010, 4, 30, by decide +kernel⟩)] := by decide +kernel

-- asp/2009/11
example : regime false ⟨2009, 7, 23, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/11" true (.day ⟨2009, 7, 23, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
-- section/2/1
example : readClause .scottishParliamentAct ⟨2009, 7, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2009, 7, 24, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 7, 23, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 7, 24, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 7, 24, by decide +kernel⟩) := by decide +kernel
example : verifies 11 2 [1] [⟨1, 0, 2, 1⟩] = true := by decide +kernel
example : directions 11 = [] := by decide +kernel

-- asp/2009/12
example : regime false ⟨2009, 8, 4, by decide +kernel⟩ = .savedOrder := by decide +kernel
example : registeredRoute "asp/2009/12" true (.day ⟨2009, 8, 4, by decide +kernel⟩) .unverified = .established (Regime.savedOrder.route) := by decide +kernel
example : start .savedOrder ⟨2009, 8, 4, by decide +kernel⟩ .ruledOut .silent = .established (.beginningOfDay ⟨2009, 8, 4, by decide +kernel⟩) := by decide +kernel
-- section/100/2
example : readClause .scottishParliamentAct ⟨2009, 8, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by decide +kernel
example : start .savedOrder ⟨2009, 8, 4, by decide +kernel⟩ .ruledOut .appointment = .needsEvidence .appointment := by decide +kernel
-- section/100/3
example : readClause .scottishParliamentAct ⟨2009, 8, 4, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved := by decide +kernel
-- section/100/4
example : readClause .scottishParliamentAct ⟨2009, 8, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2009, 8, 5, by decide +kernel⟩ := by decide +kernel
example : start .savedOrder ⟨2009, 8, 4, by decide +kernel⟩ .ruledOut (.specified ⟨2009, 8, 5, by decide +kernel⟩) = .established (.beginningOfDay ⟨2009, 8, 5, by decide +kernel⟩) := by decide +kernel
example : verifies 12 100 [0, 1, 2, 3] [⟨1, 0, 26, 1⟩, ⟨27, 0, 6, 2⟩, ⟨33, 0, 23, 1⟩, ⟨56, 0, 1, 2⟩, ⟨57, 0, 13, 1⟩, ⟨70, 0, 1, 3⟩, ⟨71, 0, 25, 1⟩, ⟨96, 0, 1, 0⟩, ⟨97, 0, 3, 1⟩, ⟨100, 0, 1, 0⟩] = true := by decide +kernel
example : directions 12 = [(1, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (2, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (3, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (4, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (5, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (6, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (7, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (8, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (9, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (10, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (11, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (12, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (13, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (14, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (15, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (16, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (17, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (18, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (19, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (20, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (21, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (22, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (23, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (24, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (25, 0, .untraced), (26, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (33, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (34, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (35, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (36, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (37, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (38, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (39, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (40, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (41, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (42, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (43, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (44, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (45, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (46, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (47, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (48, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (49, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (50, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (51, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (52, 0, .named ⟨2011, 1, 1, by decide +kernel⟩), (53, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (54, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (55, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (57, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (58, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (59, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (60, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (61, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (62, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (63, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (64, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (65, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (66, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (67, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (68, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (69, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (71, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (72, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (73, 0, .named ⟨2010, 4, 1, by decide +kernel⟩), (74, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (75, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (76, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (77, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (78, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (79, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (80, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (81, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (82, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (83, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (84, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (85, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (86, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (87, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (88, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (89, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (90, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (91, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (92, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (93, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (94, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (95, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (97, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (98, 0, .named ⟨2009, 10, 31, by decide +kernel⟩), (99, 0, .purposeOnly ⟨2009, 10, 31, by decide +kernel⟩)] := by decide +kernel

-- Duplicated, misassigned and missing units
example : verifies 2 10 [0] [⟨1, 0, 10, 0⟩, ⟨10, 0, 1, 0⟩] = false := by decide +kernel
example : verifies 2 10 [0,1] [⟨1, 0, 10, 1⟩] = false := by decide +kernel
example : verifies 2 10 [0] [⟨1, 0, 9, 0⟩] = false := by decide +kernel

-- asp 1 s.5
example : pensionsRest ⟨2009, 2, 25, by decide +kernel⟩ = some ⟨2009, 9, 1, by decide +kernel⟩ := by decide +kernel
example : pensionsSlice ⟨2009, 2, 25, by decide +kernel⟩ .established = some ⟨2009, 2, 25, by decide +kernel⟩ := by decide +kernel
example : pensionsSlice ⟨2009, 2, 25, by decide +kernel⟩ .ruledOut = some ⟨2009, 9, 1, by decide +kernel⟩ := by decide +kernel
example : pensionsSlice ⟨2009, 2, 25, by decide +kernel⟩ .unverified = none := by decide +kernel
example : moverRestriction ⟨2009, 2, 24, by decide +kernel⟩ .established = .ruledOut := by decide +kernel
example : moverRestriction ⟨2009, 2, 25, by decide +kernel⟩ .established = .established := by decide +kernel
example : moverRestriction ⟨2009, 8, 31, by decide +kernel⟩ .ruledOut = .ruledOut := by decide +kernel
example : moverRestriction ⟨2009, 8, 31, by decide +kernel⟩ .unverified = .unverified := by decide +kernel
example : moverRestriction ⟨2009, 9, 1, by decide +kernel⟩ .ruledOut = .established := by decide +kernel
example : moverRestriction ⟨2009, 9, 1, by decide +kernel⟩ .unverified = .established := by decide +kernel
example : moverRestriction ⟨2009, 9, 1, by decide +kernel⟩ .established = .established := by decide +kernel

-- asp 5 s.6 and SSI 2013/364
example : trigger (.revocation ⟨2013, 12, 31, by decide +kernel⟩ .established) = some ⟨2013, 12, 31, by decide +kernel⟩ := by decide +kernel
example : trigger (.revocation ⟨2013, 12, 31, by decide +kernel⟩ .ruledOut) = none := by decide +kernel
example : trigger (.revocation ⟨2013, 12, 31, by decide +kernel⟩ .unverified) = none := by decide +kernel
example : trigger (.rejectedQuestion ⟨2013, 12, 31, by decide +kernel⟩) = some ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
example : trigger .unknown = none := by decide +kernel
example : savedByRevocation .fife 1 = .established := by decide +kernel
example : savedByRevocation .fife 2 = .established := by decide +kernel
example : savedByRevocation .fife 3 = .established := by decide +kernel
example : savedByRevocation .fife 4 = .established := by decide +kernel
example : savedByRevocation .fife 5 = .established := by decide +kernel
example : savedByRevocation .fife 6 = .ruledOut := by decide +kernel
example : savedByRevocation .fife 7 = .established := by decide +kernel
example : savedByRevocation .fife 8 = .ruledOut := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 1 = .established := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 2 = .established := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 3 = .established := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 4 = .established := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 5 = .established := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 6 = .ruledOut := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 7 = .established := by decide +kernel
example : savedByRevocation .dumfriesAndGalloway 8 = .ruledOut := by decide +kernel
example : savedByRevocation .other 1 = .ruledOut := by decide +kernel
example : savedByRevocation .other 2 = .ruledOut := by decide +kernel
example : savedByRevocation .other 3 = .ruledOut := by decide +kernel
example : savedByRevocation .other 4 = .ruledOut := by decide +kernel
example : savedByRevocation .other 5 = .ruledOut := by decide +kernel
example : savedByRevocation .other 6 = .ruledOut := by decide +kernel
example : savedByRevocation .other 7 = .ruledOut := by decide +kernel
example : savedByRevocation .other 8 = .ruledOut := by decide +kernel
example : savedByRevocation .unknown 1 = .unverified := by decide +kernel
example : savedByRevocation .unknown 2 = .unverified := by decide +kernel
example : savedByRevocation .unknown 3 = .unverified := by decide +kernel
example : savedByRevocation .unknown 4 = .unverified := by decide +kernel
example : savedByRevocation .unknown 5 = .unverified := by decide +kernel
example : savedByRevocation .unknown 6 = .ruledOut := by decide +kernel
example : savedByRevocation .unknown 7 = .unverified := by decide +kernel
example : savedByRevocation .unknown 8 = .ruledOut := by decide +kernel

-- asp 7 ss.19(2),18(2) in SSI 2010/277 order and in reverse order
example : firstEducationEdit ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", "or", "(d)", "(ii)", "or", "(iii)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] = substituteOnce ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", "or", "(d)", "(ii)", "or", "(iii)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] ["or", "(d)", "(ii)", "or", "(iii)"] [",", "(d)", "(ii)", "or", "(iii)", "or", "(g)"] := by decide +kernel
example : secondEducationEdit ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", ",", "(d)", "(ii)", "or", "(iii)", "or", "(g)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] = substituteOnce ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", ",", "(d)", "(ii)", "or", "(iii)", "or", "(g)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] ["(d)", "(ii)"] ["(d)", "(ia)", ",", "(ii)"] := by decide +kernel
example : firstEducationEdit ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", "or", "(d)", "(ii)", "or", "(iii)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] = some ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", ",", "(d)", "(ii)", "or", "(iii)", "or", "(g)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] := by decide +kernel
example : checkedEdits .established ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", "or", "(d)", "(ii)", "or", "(iii)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] = some ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", ",", "(d)", "(ia)", ",", "(ii)", "or", "(iii)", "or", "(g)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] := by decide +kernel
example : (secondEducationEdit ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", "or", "(d)", "(ii)", "or", "(iii)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."]).bind firstEducationEdit = none := by decide +kernel
example : checkedEdits .unverified ["3", "Where", "the", "reference", "relates", "to", "a", "failure", "referred", "to", "in", "subsection", "(3)", "(c)", "or", "(d)", "(ii)", "or", "(iii)", "of", "that", "section", ",", "the", "Tribunal", "may", "require", "the", "education", "authority", "to", "take", "such", "action", "to", "rectify", "the", "failure", "as", "the", "Tribunal", "considers", "appropriate", "by", "such", "time", "as", "the", "Tribunal", "may", "require", "."] = none := by decide +kernel
example : substituteOnce ["a", "a", "a"] ["a", "a"] ["b"] = none := by decide +kernel

-- SSI 2010/115 art.2
example : offenceDay (some ⟨2010, 3, 23, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : offenceDay (some ⟨2010, 3, 24, by decide +kernel⟩) = .established := by decide +kernel
example : offenceDay none = .unverified := by decide +kernel

-- asp 12 ss.26, 100 and SSI 2009/341 art.2(4)
example : climateLatest = ⟨2011, 2, 4, by decide +kernel⟩ := by decide +kernel
example : climateLimit 44 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 45 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 46 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 47 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 48 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 49 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 50 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 51 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 52 (some ⟨2011, 1, 1, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 44 (some ⟨2011, 2, 4, by decide +kernel⟩) = .established := by decide +kernel
example : climateLimit 44 (some ⟨2011, 2, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : climateLimit 44 none = .unverified := by decide +kernel
example : climateLimit 43 (some ⟨2011, 1, 1, by decide +kernel⟩) = .unverified := by decide +kernel
example : advisoryDay .unresolved = none := by decide +kernel

-- Illustrative designation facts only
example : advisoryDay (.noLaterDay ⟨2011, 1, 1, by decide +kernel⟩) = some ⟨2011, 1, 1, by decide +kernel⟩ := by decide +kernel
example : advisoryDay (.laterDay ⟨2011, 1, 1, by decide +kernel⟩ climateLatest) = some climateLatest := by decide +kernel
example : advisoryDay (.laterDay climateLatest ⟨2011, 1, 1, by decide +kernel⟩) = none := by decide +kernel
example : advisoryDay (.laterDay ⟨2011, 1, 1, by decide +kernel⟩ ⟨2011, 1, 1, by decide +kernel⟩) = none := by decide +kernel
