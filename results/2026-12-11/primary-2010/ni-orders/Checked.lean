import UKLaw.Legislation.NorthernIrelandOrders2010

open UKLaw.Legislation.NorthernIrelandOrders2010
set_option maxHeartbeats 8000000

private def cutoff : Std.Time.PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def entries1 : List Review := [
  ⟨.body 1 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 3⟩,
  ⟨.body 2 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 3 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 4 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 15⟩,
  ⟨.body 5 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 6 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 7 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 8 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 9 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 3⟩,
  ⟨.body 10 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 3⟩,
  ⟨.body 11 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 3⟩,
  ⟨.body 12 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 13 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 14 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 3⟩,
  ⟨.body 15 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 16 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 17 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 18 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 7⟩,
  ⟨.body 19 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 20 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 5⟩,
  ⟨.body 21 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 3⟩,
  ⟨.body 22 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 23 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩,
  ⟨.schedule 2 0 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 6⟩,
  ⟨.schedule 3 0 0, 0, false, [⟨70, ⟨2010, 3, 12, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 3, 12, by decide +kernel⟩, 1⟩]
example : verify 1 cutoff entries1 69 = true := by decide +kernel
example : byOutcome entries1 = [4, 0, 65, 0] := by decide +kernel

private def entries2 : List Review := [
  ⟨.body 1 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 18⟩,
  ⟨.body 2 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 15⟩,
  ⟨.body 3 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 7⟩,
  ⟨.body 4 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 20⟩,
  ⟨.body 5 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 15⟩,
  ⟨.body 6 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 4⟩,
  ⟨.body 7 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 10⟩,
  ⟨.body 8 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 6⟩,
  ⟨.body 9 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 5⟩,
  ⟨.body 10 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 7⟩,
  ⟨.body 11 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 29⟩,
  ⟨.body 12 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 31⟩,
  ⟨.body 13 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 21⟩,
  ⟨.body 14 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 13⟩,
  ⟨.body 15 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 8⟩,
  ⟨.body 16 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 28⟩,
  ⟨.body 17 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 16⟩,
  ⟨.body 18 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 30⟩,
  ⟨.body 19 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 20 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 8⟩,
  ⟨.body 21 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 18⟩,
  ⟨.body 22 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 10⟩,
  ⟨.body 23 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 32⟩,
  ⟨.body 24 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 10⟩,
  ⟨.body 25 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 19⟩,
  ⟨.body 26 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 12⟩,
  ⟨.body 27 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 6⟩,
  ⟨.body 28 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 12⟩,
  ⟨.body 29 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 16⟩,
  ⟨.body 30 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 31 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 13⟩,
  ⟨.body 32 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 9⟩,
  ⟨.body 33 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 34 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 9⟩,
  ⟨.body 35 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 11⟩,
  ⟨.body 36 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 16⟩,
  ⟨.body 37 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 10⟩,
  ⟨.body 38 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 19⟩,
  ⟨.body 39 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 14⟩,
  ⟨.body 40 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 17⟩,
  ⟨.body 41 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 5⟩,
  ⟨.body 42 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 4⟩,
  ⟨.body 43 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 13⟩,
  ⟨.body 44 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 45 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 46 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 6⟩,
  ⟨.body 47 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 20⟩,
  ⟨.body 48 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 10⟩,
  ⟨.body 49 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 11⟩,
  ⟨.body 50 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 51 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 52 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 53 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 54 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 55 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 56 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 5⟩,
  ⟨.body 57 0, 0, true, [], .noWholeAuthorityLocated, 29⟩,
  ⟨.body 58 0, 0, true, [], .noWholeAuthorityLocated, 7⟩,
  ⟨.body 59 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 60 0, 0, true, [], .noWholeAuthorityLocated, 11⟩,
  ⟨.body 61 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 59⟩,
  ⟨.schedule 2 0 0, 0, false, [⟨247, ⟨2012, 6, 22, by decide +kernel⟩, .qualified⟩, ⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 94⟩,
  ⟨.schedule 3 0 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 16⟩,
  ⟨.schedule 4 0 0, 0, false, [⟨262, ⟨2012, 7, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩, 1⟩]
example : verify 2 cutoff entries2 862 = true := by decide +kernel
example : byOutcome entries2 = [49, 0, 813, 0] := by decide +kernel

private def entries3 : List Review := [
  ⟨.body 1 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 1 1, 0, false, [⟨147, ⟨2010, 4, 10, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 4, 10, by decide +kernel⟩, 1⟩,
  ⟨.body 1 2, 0, false, [⟨147, ⟨2010, 4, 10, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 4, 10, by decide +kernel⟩, 1⟩,
  ⟨.body 1 3, 0, false, [⟨147, ⟨2010, 4, 10, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 4, 10, by decide +kernel⟩, 1⟩,
  ⟨.body 1 4, 0, false, [⟨147, ⟨2010, 4, 10, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 4, 10, by decide +kernel⟩, 1⟩,
  ⟨.body 1 5, 0, false, [⟨147, ⟨2010, 4, 12, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 4, 12, by decide +kernel⟩, 1⟩,
  ⟨.body 2 0, 0, false, [⟨147, ⟨2010, 4, 10, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 4, 10, by decide +kernel⟩, 8⟩,
  ⟨.body 3 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.schedule 1 0 0, 0, false, [⟨147, ⟨2010, 4, 12, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 4, 12, by decide +kernel⟩, 33⟩]
example : verify 3 cutoff entries3 50 = true := by decide +kernel
example : byOutcome entries3 = [3, 46, 0, 1] := by decide +kernel

private def entries4 : List Review := [
  ⟨.body 1 0, 0, false, [⟨101, ⟨2010, 4, 6, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 4, 6, by decide +kernel⟩, 1⟩,
  ⟨.body 2 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 3 0, 0, false, [⟨101, ⟨2010, 4, 6, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 4, 6, by decide +kernel⟩, 4⟩,
  ⟨.body 4 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 5 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 6 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, false, [⟨101, ⟨2010, 4, 6, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 4, 6, by decide +kernel⟩, 62⟩,
  ⟨.schedule 2 0 0, 0, false, [⟨101, ⟨2010, 4, 6, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 4, 6, by decide +kernel⟩, 16⟩,
  ⟨.schedule 3 0 0, 0, false, [⟨101, ⟨2010, 4, 6, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 4, 6, by decide +kernel⟩, 1⟩]
example : verify 4 cutoff entries4 95 = true := by decide +kernel
example : byOutcome entries4 = [11, 0, 84, 0] := by decide +kernel

private def entries5 : List Review := [
  ⟨.body 1 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 2 0, 0, true, [], .noWholeAuthorityLocated, 1⟩]
example : verify 5 cutoff entries5 2 = true := by decide +kernel
example : byOutcome entries5 = [2, 0, 0, 0] := by decide +kernel

private def entries7 : List Review := [
  ⟨.body 1 0, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 6⟩,
  ⟨.body 2 0, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 12⟩,
  ⟨.body 3 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 3 1, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 3 2, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 8⟩,
  ⟨.body 3 3, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 3 4, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 3 5, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 3 6, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 3 7, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 4 0, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 6⟩,
  ⟨.body 5 0, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 11⟩,
  ⟨.body 6 0, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 13⟩,
  ⟨.body 7 0, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 8⟩,
  ⟨.body 8 0, 0, false, [⟨227, ⟨2011, 8, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 8, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 9 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 10 0, 0, true, [], .noWholeAuthorityLocated, 20⟩,
  ⟨.body 11 0, 0, true, [], .noWholeAuthorityLocated, 9⟩,
  ⟨.body 12 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 13 0, 0, true, [], .noWholeAuthorityLocated, 12⟩,
  ⟨.body 14 0, 0, true, [], .noWholeAuthorityLocated, 4⟩,
  ⟨.body 15 0, 0, true, [], .noWholeAuthorityLocated, 19⟩,
  ⟨.body 16 0, 0, true, [], .noWholeAuthorityLocated, 9⟩,
  ⟨.body 17 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 18 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 19 0, 0, true, [], .noWholeAuthorityLocated, 13⟩,
  ⟨.body 20 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 21 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 22 0, 0, true, [], .noWholeAuthorityLocated, 15⟩,
  ⟨.body 23 0, 0, true, [], .noWholeAuthorityLocated, 4⟩,
  ⟨.body 24 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 25 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 26 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 27 0, 0, true, [], .noWholeAuthorityLocated, 1⟩]
example : verify 7 cutoff entries7 218 = true := by decide +kernel
example : byOutcome entries7 = [143, 0, 74, 1] := by decide +kernel

private def entries9 : List Review := [
  ⟨.body 1 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 2 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 3 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 4⟩,
  ⟨.body 4 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 7⟩,
  ⟨.body 5 0, 0, false, [⟨251, ⟨2010, 12, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 3⟩,
  ⟨.body 6 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 7 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 8 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 9 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 8⟩,
  ⟨.body 10 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 11 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 12 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 13 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 14 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 15 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 16 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 17 0, 0, false, [⟨251, ⟨2010, 7, 31, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 7, 31, by decide +kernel⟩, 1⟩,
  ⟨.body 18 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 19 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 20 0, 0, true, [], .noWholeAuthorityLocated, 1⟩]
example : verify 9 cutoff entries9 40 = true := by decide +kernel
example : byOutcome entries9 = [5, 35, 0, 0] := by decide +kernel

private def entries10 : List Review := [
  ⟨.body 1 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 6⟩,
  ⟨.body 2 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 14⟩,
  ⟨.body 3 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 8⟩,
  ⟨.body 4 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 3⟩,
  ⟨.body 5 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 6⟩,
  ⟨.body 6 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 6 1, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 4⟩,
  ⟨.body 6 2, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 1⟩,
  ⟨.body 6 3, 0, false, [], .noWholeAuthorityLocated, 4⟩,
  ⟨.body 6 4, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 3⟩,
  ⟨.body 6 5, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 1⟩,
  ⟨.body 6 6, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 3⟩,
  ⟨.body 6 7, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 1⟩,
  ⟨.body 7 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 8⟩,
  ⟨.body 8 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 8⟩,
  ⟨.body 9 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 14⟩,
  ⟨.body 10 0, 0, false, [], .noWholeAuthorityLocated, 16⟩,
  ⟨.body 11 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 9⟩,
  ⟨.body 12 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 14⟩,
  ⟨.body 13 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 10⟩,
  ⟨.body 14 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 3⟩,
  ⟨.body 15 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 23⟩,
  ⟨.body 16 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 6⟩,
  ⟨.body 17 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 10⟩,
  ⟨.body 18 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 12⟩,
  ⟨.body 19 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 5⟩,
  ⟨.body 20 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 9⟩,
  ⟨.body 21 0, 0, false, [], .noWholeAuthorityLocated, 17⟩,
  ⟨.body 22 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 7⟩,
  ⟨.body 23 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 6⟩,
  ⟨.body 24 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 16⟩,
  ⟨.body 25 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 14⟩,
  ⟨.body 26 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 7⟩,
  ⟨.body 27 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 3⟩,
  ⟨.body 28 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 3⟩,
  ⟨.body 29 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 11⟩,
  ⟨.body 30 0, 0, false, [⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 6, 17, by decide +kernel⟩, 1⟩,
  ⟨.body 31 0, 0, false, [⟨31, ⟨2013, 3, 17, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2013, 3, 17, by decide +kernel⟩, 18⟩,
  ⟨.body 32 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 15⟩,
  ⟨.body 33 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 11⟩,
  ⟨.body 34 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 5⟩,
  ⟨.body 35 0, 0, true, [], .noWholeAuthorityLocated, 4⟩,
  ⟨.body 36 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 37 0, 0, true, [], .noWholeAuthorityLocated, 8⟩,
  ⟨.body 38 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 38 1, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 1⟩,
  ⟨.body 38 2, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 3⟩,
  ⟨.body 38 3, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .qualified⟩, ⟨31, ⟨2013, 3, 17, by decide +kernel⟩, .qualified⟩, ⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 39 0, 0, true, [], .noWholeAuthorityLocated, 4⟩,
  ⟨.body 40 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 13, by decide +kernel⟩, 40⟩,
  ⟨.schedule 2 0 0, 0, false, [⟨309, ⟨2010, 9, 13, by decide +kernel⟩, .qualified⟩, ⟨31, ⟨2013, 3, 17, by decide +kernel⟩, .qualified⟩, ⟨138, ⟨2013, 6, 17, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩]
example : verify 10 cutoff entries10 401 = true := by decide +kernel
example : byOutcome entries10 = [18, 342, 0, 41] := by decide +kernel

private def entries12 : List Review := [
  ⟨.body 1 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 2 0, 0, true, [], .noWholeAuthorityLocated, 8⟩,
  ⟨.body 3 0, 0, false, [⟨222, ⟨2011, 6, 19, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2011, 6, 19, by decide +kernel⟩, 1⟩,
  ⟨.body 4 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 5 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 6 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 7 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 8 0, 0, true, [], .noWholeAuthorityLocated, 4⟩,
  ⟨.body 9 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, true, [], .noWholeAuthorityLocated, 17⟩,
  ⟨.schedule 2 0 0, 0, true, [], .noWholeAuthorityLocated, 1⟩]
example : verify 12 cutoff entries12 52 = true := by decide +kernel
example : byOutcome entries12 = [51, 1, 0, 0] := by decide +kernel

private def entries13 : List Review := [
  ⟨.body 1 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 2 0, 0, true, [], .noWholeAuthorityLocated, 7⟩,
  ⟨.body 3 0, 0, true, [], .noWholeAuthorityLocated, 10⟩,
  ⟨.body 4 0, 0, false, [], .noWholeAuthorityLocated, 10⟩,
  ⟨.body 5 0, 0, false, [], .noWholeAuthorityLocated, 8⟩,
  ⟨.body 6 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 7 0, 0, false, [], .noWholeAuthorityLocated, 21⟩,
  ⟨.body 8 0, 0, true, [], .noWholeAuthorityLocated, 10⟩,
  ⟨.body 9 0, 0, false, [], .noWholeAuthorityLocated, 13⟩,
  ⟨.body 10 0, 0, false, [⟨327, ⟨2010, 9, 23, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 23, by decide +kernel⟩, 1⟩,
  ⟨.body 11 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 11 1, 0, false, [⟨341, ⟨2010, 10, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 11 2, 0, false, [⟨341, ⟨2010, 11, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 11 3, 0, false, [⟨341, ⟨2010, 10, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 11 4, 0, false, [⟨341, ⟨2010, 11, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 11 5, 0, false, [⟨430, ⟨2011, 12, 16, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 11 6, 0, false, [⟨341, ⟨2010, 11, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 12 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 12 1, 0, false, [⟨341, ⟨2010, 10, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 12 2, 0, false, [⟨341, ⟨2010, 11, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 12 3, 0, false, [⟨341, ⟨2010, 11, 1, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 12 4, 0, false, [⟨341, ⟨2010, 10, 1, by decide +kernel⟩, .qualified⟩, ⟨341, ⟨2010, 11, 1, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2010, 11, 1, by decide +kernel⟩, 1⟩,
  ⟨.body 12 5, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 12 5, 1, false, [⟨430, ⟨2011, 12, 16, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2011, 12, 16, by decide +kernel⟩, 1⟩,
  ⟨.body 12 5, 2, false, [⟨430, ⟨2011, 12, 16, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2011, 12, 16, by decide +kernel⟩, 1⟩,
  ⟨.body 12 5, 3, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 13 0, 0, false, [⟨327, ⟨2010, 9, 23, by decide +kernel⟩, .qualified⟩, ⟨327, ⟨2010, 10, 15, by decide +kernel⟩, .qualified⟩, ⟨327, ⟨2011, 4, 11, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 4, 11, by decide +kernel⟩, 6⟩,
  ⟨.body 14 0, 0, true, [], .noWholeAuthorityLocated, 8⟩,
  ⟨.body 15 0, 0, false, [], .noWholeAuthorityLocated, 8⟩,
  ⟨.body 16 0, 0, false, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 17 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 18 0, 0, false, [], .noWholeAuthorityLocated, 8⟩,
  ⟨.body 19 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 20 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 21 0, 0, false, [⟨327, ⟨2010, 9, 23, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2010, 9, 23, by decide +kernel⟩, 1⟩,
  ⟨.body 22 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 23 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 24 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 25 0, 0, false, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 26 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 26 1, 0, false, [⟨213, ⟨2011, 6, 20, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 26 2, 0, false, [⟨213, ⟨2011, 6, 20, by decide +kernel⟩, .qualified⟩, ⟨213, ⟨2011, 6, 20, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 26 3, 0, false, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 26 4, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 26 5, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 27 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 28 0, 0, true, [], .noWholeAuthorityLocated, 7⟩,
  ⟨.body 29 0, 0, true, [], .noWholeAuthorityLocated, 10⟩,
  ⟨.body 30 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 31 0, 0, false, [⟨424, ⟨2012, 12, 3, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2012, 12, 3, by decide +kernel⟩, 4⟩,
  ⟨.body 32 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 32 1, 0, false, [⟨424, ⟨2012, 12, 3, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 12, 3, by decide +kernel⟩, 1⟩,
  ⟨.body 32 2, 0, false, [⟨424, ⟨2012, 12, 3, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2012, 12, 3, by decide +kernel⟩, 1⟩,
  ⟨.body 32 3, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 33 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 34 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 34 1, 0, false, [⟨327, ⟨2010, 9, 23, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 34 2, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 34 3, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 35 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 36 0, 0, true, [], .noWholeAuthorityLocated, 21⟩,
  ⟨.body 37 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, false, [], .noWholeAuthorityLocated, 69⟩,
  ⟨.schedule 2 0 0, 0, false, [], .noWholeAuthorityLocated, 10⟩,
  ⟨.schedule 3 0 0, 0, true, [], .noWholeAuthorityLocated, 45⟩,
  ⟨.schedule 4 0 0, 0, false, [], .noWholeAuthorityLocated, 1⟩]
example : verify 13 cutoff entries13 373 = true := by decide +kernel
example : byOutcome entries13 = [170, 16, 9, 178] := by decide +kernel

private def entries14 : List Review := [
  ⟨.body 1 0, 0, true, [], .noWholeAuthorityLocated, 9⟩,
  ⟨.body 2 0, 0, true, [], .noWholeAuthorityLocated, 14⟩,
  ⟨.body 3 0, 0, true, [], .noWholeAuthorityLocated, 39⟩,
  ⟨.body 4 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 5 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 6 0, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2017, 9, 4, by decide +kernel⟩, 4⟩,
  ⟨.body 7 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 8 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 8 1, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 8 2, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 9 0, 0, true, [], .noWholeAuthorityLocated, 7⟩,
  ⟨.body 10 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2017, 9, 4, by decide +kernel⟩, 1⟩,
  ⟨.schedule 2 0 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 2 1 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 2 2 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 2 3 0, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2017, 9, 4, by decide +kernel⟩, 1⟩,
  ⟨.schedule 2 4 0, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2017, 9, 4, by decide +kernel⟩, 1⟩,
  ⟨.schedule 2 5 0, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2017, 9, 4, by decide +kernel⟩, 1⟩,
  ⟨.schedule 2 6 0, 0, false, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 2 6 1, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2017, 9, 4, by decide +kernel⟩, 1⟩,
  ⟨.schedule 2 6 2, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .whole⟩], .wholeStarted ⟨2017, 9, 4, by decide +kernel⟩, 1⟩,
  ⟨.schedule 2 6 3, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 2 6 4, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 2 7 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.schedule 3 0 0, 0, false, [⟨34, ⟨2017, 9, 4, by decide +kernel⟩, .qualified⟩], .noWholeAuthorityLocated, 1⟩]
example : verify 14 cutoff entries14 96 = true := by decide +kernel
example : byOutcome entries14 = [80, 10, 0, 6] := by decide +kernel

private def entries15 : List Review := [
  ⟨.body 1 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 2 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 3 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 4 0, 0, true, [], .noWholeAuthorityLocated, 8⟩,
  ⟨.body 5 0, 0, true, [], .noWholeAuthorityLocated, 22⟩,
  ⟨.body 6 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 7 0, 0, true, [], .noWholeAuthorityLocated, 5⟩,
  ⟨.body 8 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 9 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.schedule 1 0 0, 0, true, [], .noWholeAuthorityLocated, 21⟩]
example : verify 15 cutoff entries15 80 = true := by decide +kernel
example : byOutcome entries15 = [80, 0, 0, 0] := by decide +kernel

private def entries16 : List Review := [
  ⟨.body 1 0, 0, false, [⟨13, ⟨2011, 6, 30, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 6, 30, by decide +kernel⟩, 3⟩,
  ⟨.body 2 0, 0, false, [⟨13, ⟨2011, 6, 30, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 6, 30, by decide +kernel⟩, 1⟩,
  ⟨.body 3 0, 0, false, [⟨13, ⟨2011, 6, 30, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 6, 30, by decide +kernel⟩, 1⟩,
  ⟨.body 4 0, 0, false, [⟨13, ⟨2011, 6, 30, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 6, 30, by decide +kernel⟩, 10⟩,
  ⟨.body 5 0, 0, true, [], .noWholeAuthorityLocated, 6⟩,
  ⟨.body 6 0, 0, false, [⟨13, ⟨2011, 6, 30, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 6, 30, by decide +kernel⟩, 1⟩,
  ⟨.body 7 0, 0, true, [], .noWholeAuthorityLocated, 3⟩,
  ⟨.body 8 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.body 9 0, 0, true, [], .noWholeAuthorityLocated, 1⟩,
  ⟨.schedule 1 0 0, 0, false, [⟨13, ⟨2011, 6, 30, by decide +kernel⟩, .remainder⟩], .fullyStartedBy ⟨2011, 6, 30, by decide +kernel⟩, 51⟩]
example : verify 16 cutoff entries16 78 = true := by decide +kernel
example : byOutcome entries16 = [11, 0, 67, 0] := by decide +kernel

example : 4 + 49 + 3 + 11 + 2 + 143 + 5 + 18 + 51 + 170 + 80 + 80 + 11 = 627 := by decide +kernel
example : 0 + 0 + 46 + 0 + 0 + 0 + 35 + 342 + 1 + 16 + 10 + 0 + 0 = 450 := by decide +kernel
example : 65 + 813 + 0 + 84 + 0 + 74 + 0 + 0 + 0 + 9 + 0 + 0 + 67 = 1112 := by decide +kernel
example : 0 + 0 + 1 + 0 + 0 + 1 + 0 + 41 + 0 + 178 + 6 + 0 + 0 = 227 := by decide +kernel
example : 627 + 450 + 1112 + 227 = 2416 := by decide +kernel
example : 26 + 46 + 91 + 25 + 42 + 8 + 17 + 24 + 17 + 3 + 1 + 7 + 6 + 3 + 2 + 2 + 10 + 11 = 341 := by decide +kernel

example : forestryEntry 1 = some 309 := by decide +kernel
example : forestryEntry 2 = none := by decide +kernel
example : forestryEntry 3 = some 309 := by decide +kernel
example : forestryEntry 4 = some 309 := by decide +kernel
example : forestryEntry 5 = some 309 := by decide +kernel
example : forestryEntry 6 = some 31 := by decide +kernel
example : forestryEntry 7 = some 309 := by decide +kernel
example : forestryEntry 8 = some 309 := by decide +kernel
example : forestry1953 1 "" = some 309 := by decide +kernel
example : forestry1953 2 "" = some 309 := by decide +kernel
example : forestry1953 3 "" = some 309 := by decide +kernel
example : forestry1953 9 "" = some 309 := by decide +kernel
example : forestry1953 10 "" = some 309 := by decide +kernel
example : forestry1953 11 "" = some 309 := by decide +kernel
example : forestry1953 12 "" = some 309 := by decide +kernel
example : forestry1953 15 "" = some 309 := by decide +kernel
example : forestry1953 16 "" = some 309 := by decide +kernel
example : forestry1953 17 "" = some 309 := by decide +kernel
example : forestry1953 18 "" = some 309 := by decide +kernel
example : forestry1953 19 "" = some 309 := by decide +kernel
example : forestry1953 20 "" = some 309 := by decide +kernel
example : forestry1953 14 "1B" = some 309 := by decide +kernel
example : forestry1953 14 "1C" = some 309 := by decide +kernel
example : forestry1953 14 "1" = some 31 := by decide +kernel
example : forestry1953 14 "1A" = some 31 := by decide +kernel
example : forestry1953 14 "2" = some 31 := by decide +kernel
example : forestry1953 14 "3" = some 31 := by decide +kernel
example : forestry1953 14 "4" = some 31 := by decide +kernel
example : forestry1953 13 "" = some 138 := by decide +kernel
example : forestry1953 22 "" = some 138 := by decide +kernel
example : forestry1953 14 "" = none := by decide +kernel
example : welfareEntry327 1 "" = false := by decide +kernel
example : welfareEntry327 2 "" = false := by decide +kernel
example : welfareEntry327 3 "" = false := by decide +kernel
example : welfareEntry327 4 "" = false := by decide +kernel
example : welfareEntry327 5 "" = true := by decide +kernel
example : welfareEntry327 6 "" = false := by decide +kernel
example : welfareEntry327 7 "" = false := by decide +kernel
example : welfareEntry327 8 "" = false := by decide +kernel
example : welfareEntry327 9 "" = false := by decide +kernel
example : welfareEntry327 10 "" = false := by decide +kernel
example : welfareEntry327 11 "" = false := by decide +kernel
example : welfareEntry327 12 "" = false := by decide +kernel
example : welfareEntry327 13 "" = true := by decide +kernel
example : welfareEntry327 14 "" = false := by decide +kernel
example : welfareEntry327 15 "" = false := by decide +kernel
example : welfareEntry327 16 "" = false := by decide +kernel
example : welfareEntry327 17 "" = false := by decide +kernel
example : welfareEntry327 18 "" = false := by decide +kernel
example : welfareEntry327 19 "" = false := by decide +kernel
example : welfareEntry327 20 "" = false := by decide +kernel
example : welfareEntry327 21 "" = true := by decide +kernel
example : welfareEntry327 22 "" = true := by decide +kernel
example : welfareEntry327 23 "" = true := by decide +kernel
example : welfareEntry327 24 "" = true := by decide +kernel
example : welfareEntry327 25 "" = true := by decide +kernel
example : welfareEntry327 26 "" = false := by decide +kernel
example : welfareEntry327 27 "" = true := by decide +kernel
example : welfareEntry327 28 "" = false := by decide +kernel
example : welfareEntry327 29 "6(3)" = false := by decide +kernel
example : welfareEntry327 29 "13" = true := by decide +kernel
example : welfareEntry327 29 "14(3)" = true := by decide +kernel
example : roadsEntry 1 = some ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 2 = some ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 3 = some ⟨2017, 9, 4, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 4 = some ⟨2017, 9, 4, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 5 = some ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 6 = some ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 7 = some ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 8 = some ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 9 = some ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : roadsEntry 10 = some ⟨2017, 9, 4, by decide +kernel⟩ := by decide +kernel
example : appliesSectionSix .ruledOut .established .established = .established := by decide +kernel
example : appliesSectionSix .ruledOut .established .ruledOut = .ruledOut := by decide +kernel
example : appliesSectionSix .ruledOut .established .unverified = .unverified := by decide +kernel
example : appliesSectionSix .established .ruledOut .ruledOut = .established := by decide +kernel
example : industrialCourt ⟨2011, 6, 18, by decide +kernel⟩ = false := by decide +kernel
example : industrialCourt ⟨2011, 6, 19, by decide +kernel⟩ = true := by decide +kernel
example : oldApplication .established .established = .established := by decide +kernel
example : oldApplication .established .ruledOut = .ruledOut := by decide +kernel
example : publicationExemption .established .established .ruledOut = .established := by decide +kernel
example : publicationExemption .ruledOut .unverified .established = .established := by decide +kernel
example : publicationExemption .established .unverified .ruledOut = .unverified := by decide +kernel
example : mayIssue .established .established .established .unverified = .unverified := by decide +kernel
example : mayIssue .established .established .established .ruledOut = .ruledOut := by decide +kernel
example : mayIssue .established .established .established .established = .established := by decide +kernel
example : ceases (.refusalNoAppeal ⟨2012, 7, 1, by decide +kernel⟩) = some ⟨2012, 7, 29, by decide +kernel⟩ := by decide +kernel
example : ceases (.appealDisposalOrWithdrawal ⟨2012, 8, 5, by decide +kernel⟩) = some ⟨2012, 9, 2, by decide +kernel⟩ := by decide +kernel
example : ceases (.granted ⟨2012, 7, 3, by decide +kernel⟩) = some ⟨2012, 7, 3, by decide +kernel⟩ := by decide +kernel
example : ceases .unresolved = none := by decide +kernel
