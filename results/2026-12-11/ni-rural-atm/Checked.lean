import UKLaw.Legislation.RuralATMRates

open Std.Time UKLaw UKLaw.Legislation.RuralATMRates
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def designatedWards : List Ward := [
  ⟨"Antrim and Newtownabbey", "Aldergrove"⟩,
  ⟨"Antrim and Newtownabbey", "Ballynure"⟩,
  ⟨"Antrim and Newtownabbey", "Doagh"⟩,
  ⟨"Antrim and Newtownabbey", "Parkgate"⟩,
  ⟨"Antrim and Newtownabbey", "Templepatrick"⟩,
  ⟨"Antrim and Newtownabbey", "Toome"⟩,
  ⟨"Ards and North Down", "Ballygowan"⟩,
  ⟨"Ards and North Down", "Ballywalter"⟩,
  ⟨"Ards and North Down", "Carrowdore"⟩,
  ⟨"Ards and North Down", "Killinchy"⟩,
  ⟨"Ards and North Down", "Kircubbin"⟩,
  ⟨"Ards and North Down", "Portaferry"⟩,
  ⟨"Ards and North Down", "Portavogie"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Aghagallon"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Blackwatertown"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Donaghcloney"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Gilford"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Gransha"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Hamiltonsbawn"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Keady"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Loughbrickland"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Loughgall"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Magheralin"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Markethill"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Navan"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Rathfriland"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Richhill"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Seagahan"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Tandragee"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "The Birches"⟩,
  ⟨"Armagh City, Banbridge and Craigavon", "Waringstown"⟩,
  ⟨"Causeway Coast and Glens", "Aghadowey"⟩,
  ⟨"Causeway Coast and Glens", "Ballykelly"⟩,
  ⟨"Causeway Coast and Glens", "Clogh Mills"⟩,
  ⟨"Causeway Coast and Glens", "Dervock"⟩,
  ⟨"Causeway Coast and Glens", "Dungiven"⟩,
  ⟨"Causeway Coast and Glens", "Dunloy"⟩,
  ⟨"Causeway Coast and Glens", "Feeny"⟩,
  ⟨"Causeway Coast and Glens", "Garvagh"⟩,
  ⟨"Causeway Coast and Glens", "Giant’s Causeway"⟩,
  ⟨"Causeway Coast and Glens", "Greysteel"⟩,
  ⟨"Causeway Coast and Glens", "Kilrea"⟩,
  ⟨"Causeway Coast and Glens", "Loughguile and Stranocum"⟩,
  ⟨"Causeway Coast and Glens", "Lurigethan"⟩,
  ⟨"Causeway Coast and Glens", "Macosquin"⟩,
  ⟨"Causeway Coast and Glens", "Magilligan"⟩,
  ⟨"Causeway Coast and Glens", "Rasharkin"⟩,
  ⟨"Causeway Coast and Glens", "Torr Head and Rathlin"⟩,
  ⟨"Derry City and Strabane", "Artigarvan"⟩,
  ⟨"Derry City and Strabane", "Castlederg"⟩,
  ⟨"Derry City and Strabane", "Claudy"⟩,
  ⟨"Derry City and Strabane", "Culmore"⟩,
  ⟨"Derry City and Strabane", "Dunnamanagh"⟩,
  ⟨"Derry City and Strabane", "Eglinton"⟩,
  ⟨"Derry City and Strabane", "Enagh"⟩,
  ⟨"Derry City and Strabane", "Glenderg"⟩,
  ⟨"Derry City and Strabane", "Glenelly Valley"⟩,
  ⟨"Derry City and Strabane", "Newtownstewart"⟩,
  ⟨"Derry City and Strabane", "Park"⟩,
  ⟨"Derry City and Strabane", "Sion Mills"⟩,
  ⟨"Derry City and Strabane", "Slievekirk"⟩,
  ⟨"Fermanagh and Omagh", "Ballinamallard"⟩,
  ⟨"Fermanagh and Omagh", "Belcoo and Garrison"⟩,
  ⟨"Fermanagh and Omagh", "Belleek and Boa"⟩,
  ⟨"Fermanagh and Omagh", "Beragh"⟩,
  ⟨"Fermanagh and Omagh", "Boho, Cleenish and Letterbreen"⟩,
  ⟨"Fermanagh and Omagh", "Brookeborough"⟩,
  ⟨"Fermanagh and Omagh", "Derrygonnelly"⟩,
  ⟨"Fermanagh and Omagh", "Derrylin"⟩,
  ⟨"Fermanagh and Omagh", "Donagh"⟩,
  ⟨"Fermanagh and Omagh", "Dromore"⟩,
  ⟨"Fermanagh and Omagh", "Drumquin"⟩,
  ⟨"Fermanagh and Omagh", "Ederney and Kesh"⟩,
  ⟨"Fermanagh and Omagh", "Fairy Water"⟩,
  ⟨"Fermanagh and Omagh", "Fintona"⟩,
  ⟨"Fermanagh and Omagh", "Florence Court and Kinawley"⟩,
  ⟨"Fermanagh and Omagh", "Irvinestown"⟩,
  ⟨"Fermanagh and Omagh", "Lisbellaw"⟩,
  ⟨"Fermanagh and Omagh", "Lisnaskea"⟩,
  ⟨"Fermanagh and Omagh", "Maguiresbridge"⟩,
  ⟨"Fermanagh and Omagh", "Newtownbutler"⟩,
  ⟨"Fermanagh and Omagh", "Newtownsaville"⟩,
  ⟨"Fermanagh and Omagh", "Owenkillew"⟩,
  ⟨"Fermanagh and Omagh", "Rosslea"⟩,
  ⟨"Fermanagh and Omagh", "Sixmilecross"⟩,
  ⟨"Fermanagh and Omagh", "Tempo"⟩,
  ⟨"Fermanagh and Omagh", "Termon"⟩,
  ⟨"Fermanagh and Omagh", "Trillick"⟩,
  ⟨"Lisburn and Castlereagh", "Ballinderry"⟩,
  ⟨"Lisburn and Castlereagh", "Ballymacbrennan"⟩,
  ⟨"Lisburn and Castlereagh", "Dromara"⟩,
  ⟨"Lisburn and Castlereagh", "Drumbo"⟩,
  ⟨"Lisburn and Castlereagh", "Glenavy"⟩,
  ⟨"Lisburn and Castlereagh", "Hillsborough"⟩,
  ⟨"Lisburn and Castlereagh", "Lagan"⟩,
  ⟨"Lisburn and Castlereagh", "Magheraberry (Lisburn and Castlereagh)"⟩,
  ⟨"Lisburn and Castlereagh", "Maze"⟩,
  ⟨"Lisburn and Castlereagh", "Moira"⟩,
  ⟨"Lisburn and Castlereagh", "Moneyreagh"⟩,
  ⟨"Lisburn and Castlereagh", "Ravernet"⟩,
  ⟨"Lisburn and Castlereagh", "Stonyford"⟩,
  ⟨"Mid and East Antrim", "Ahoghill"⟩,
  ⟨"Mid and East Antrim", "Ballycarry and Glynn"⟩,
  ⟨"Mid and East Antrim", "Broughshane"⟩,
  ⟨"Mid and East Antrim", "Carnlough and Glenarm"⟩,
  ⟨"Mid and East Antrim", "Cullybackey"⟩,
  ⟨"Mid and East Antrim", "Glenravel"⟩,
  ⟨"Mid and East Antrim", "Glenwhirry"⟩,
  ⟨"Mid and East Antrim", "Grange"⟩,
  ⟨"Mid and East Antrim", "Islandmagee"⟩,
  ⟨"Mid and East Antrim", "Kells"⟩,
  ⟨"Mid and East Antrim", "Maine"⟩,
  ⟨"Mid and East Antrim", "Portglenone"⟩,
  ⟨"Mid and East Antrim", "Slemish"⟩,
  ⟨"Mid and East Antrim", "Whitehead South"⟩,
  ⟨"Mid Ulster", "Ardboe"⟩,
  ⟨"Mid Ulster", "Augher and Clogher"⟩,
  ⟨"Mid Ulster", "Aughnacloy"⟩,
  ⟨"Mid Ulster", "Ballygawley"⟩,
  ⟨"Mid Ulster", "Ballymaguigan"⟩,
  ⟨"Mid Ulster", "Bellaghy"⟩,
  ⟨"Mid Ulster", "Caledon"⟩,
  ⟨"Mid Ulster", "Castlecaulfield"⟩,
  ⟨"Mid Ulster", "Castledawson"⟩,
  ⟨"Mid Ulster", "Coagh"⟩,
  ⟨"Mid Ulster", "Donaghmore"⟩,
  ⟨"Mid Ulster", "Draperstown"⟩,
  ⟨"Mid Ulster", "Fivemiletown"⟩,
  ⟨"Mid Ulster", "Killyman"⟩,
  ⟨"Mid Ulster", "Lissan"⟩,
  ⟨"Mid Ulster", "Lower Glenshane"⟩,
  ⟨"Mid Ulster", "Maghera"⟩,
  ⟨"Mid Ulster", "Moy"⟩,
  ⟨"Mid Ulster", "Oaklands"⟩,
  ⟨"Mid Ulster", "Pomeroy"⟩,
  ⟨"Mid Ulster", "Stewartstown"⟩,
  ⟨"Mid Ulster", "Swatragh"⟩,
  ⟨"Mid Ulster", "Tamlaght O’Crilly"⟩,
  ⟨"Mid Ulster", "The Loup"⟩,
  ⟨"Mid Ulster", "Tobermore"⟩,
  ⟨"Mid Ulster", "Valley"⟩,
  ⟨"Mid Ulster", "Washing Bay"⟩,
  ⟨"Newry, Mourne and Down", "Annalong"⟩,
  ⟨"Newry, Mourne and Down", "Ballydugan"⟩,
  ⟨"Newry, Mourne and Down", "Ballyward"⟩,
  ⟨"Newry, Mourne and Down", "Camlough"⟩,
  ⟨"Newry, Mourne and Down", "Castlewellan"⟩,
  ⟨"Newry, Mourne and Down", "Crossgar and Killyleagh"⟩,
  ⟨"Newry, Mourne and Down", "Crossmaglen"⟩,
  ⟨"Newry, Mourne and Down", "Derryboy"⟩,
  ⟨"Newry, Mourne and Down", "Drumaness"⟩,
  ⟨"Newry, Mourne and Down", "Dundrum"⟩,
  ⟨"Newry, Mourne and Down", "Fathom"⟩,
  ⟨"Newry, Mourne and Down", "Forkhill"⟩,
  ⟨"Newry, Mourne and Down", "Hilltown"⟩,
  ⟨"Newry, Mourne and Down", "Lecale"⟩,
  ⟨"Newry, Mourne and Down", "Mayobridge"⟩,
  ⟨"Newry, Mourne and Down", "Mullaghbane"⟩,
  ⟨"Newry, Mourne and Down", "Newtownhamilton"⟩,
  ⟨"Newry, Mourne and Down", "Rostrevor"⟩,
  ⟨"Newry, Mourne and Down", "Saintfield"⟩,
  ⟨"Newry, Mourne and Down", "Strangford"⟩,
  ⟨"Newry, Mourne and Down", "Tollymore"⟩,
  ⟨"Newry, Mourne and Down", "Whitecross"⟩
]

def affirmations : List AffirmedOrder := [
  ⟨⟨2024, 5, 14, by decide +kernel⟩, ⟨2025, 4, 1, by decide +kernel⟩⟩,
  ⟨⟨2025, 3, 10, by decide +kernel⟩, ⟨2026, 4, 1, by decide +kernel⟩⟩,
  ⟨⟨2026, 3, 10, by decide +kernel⟩, ⟨2027, 4, 1, by decide +kernel⟩⟩
]

def verifiedTimeline : ReviewedTimeline :=
  ⟨⟨2024, 5, 14, by decide +kernel⟩, ⟨2026, 12, 11, by decide +kernel⟩, ⟨2023, 4, 1, by decide +kernel⟩, affirmations⟩

example : (designatedWards.eraseDups.length = 164) ∧
    (designatedWards.map Ward.district).eraseDups.length = 10 := by decide +kernel

example : affirmations.map AffirmedOrder.starts = [⟨2024, 5, 15, by decide +kernel⟩, ⟨2025, 3, 11, by decide +kernel⟩, ⟨2026, 3, 11, by decide +kernel⟩] := by decide +kernel

example : verifiedTimeline.dateLimitAt ⟨2024, 5, 14, by decide +kernel⟩ = .established ⟨2023, 4, 1, by decide +kernel⟩ ∧
    verifiedTimeline.dateLimitAt ⟨2024, 5, 15, by decide +kernel⟩ = .established ⟨2025, 4, 1, by decide +kernel⟩ ∧
    verifiedTimeline.dateLimitAt ⟨2025, 3, 11, by decide +kernel⟩ = .established ⟨2026, 4, 1, by decide +kernel⟩ ∧
    verifiedTimeline.dateLimitAt ⟨2026, 3, 11, by decide +kernel⟩ = .established ⟨2027, 4, 1, by decide +kernel⟩ :=
  by decide +kernel

def verifiedRuralMachine : MachineFacts :=
  ⟨.established, .established, .established, some ⟨"Antrim and Newtownabbey", "Aldergrove"⟩⟩

example : currentYearListing verifiedTimeline designatedWards ⟨2024, 5, 14, by decide +kernel⟩ verifiedRuralMachine =
    .outsideRule ∧
    currentYearListing verifiedTimeline designatedWards ⟨2024, 5, 15, by decide +kernel⟩ verifiedRuralMachine =
      .established .distinguishedInNAVListAsWhollyExempt ∧
    currentYearListing verifiedTimeline designatedWards ⟨2026, 12, 11, by decide +kernel⟩ verifiedRuralMachine =
      .established .distinguishedInNAVListAsWhollyExempt ∧
    currentYearListing verifiedTimeline designatedWards ⟨2026, 12, 11, by decide +kernel⟩
      { verifiedRuralMachine with separatelyRatedHereditament := .ruledOut } = .outsideRule ∧
    currentYearListing verifiedTimeline designatedWards ⟨2026, 12, 11, by decide +kernel⟩
      { verifiedRuralMachine with ward := some ⟨"Belfast", "Aldergrove"⟩ } = .outsideRule := by decide +kernel

example : yearCovered 2026 ⟨2027, 4, 1, by decide +kernel⟩ = true ∧
    yearCovered 2027 ⟨2027, 4, 1, by decide +kernel⟩ = false := by decide +kernel
