import UKLaw.Core

namespace UKLaw.RentersRightsSources

open Std.Time

inductive Region where
  | westMidlands
  | eastOfEngland
  | eastMidlands
  | southEast
  | yorkshireAndHumber
  | northWest
  | northEast
  | london
  | southWest
deriving DecidableEq, Repr

structure RegionalStart where
  region : Region
  entryDay : PlainDate
  dutyDay : PlainDate
  areas : List String
deriving Repr

def regulationMakingStart : PlainDate := ⟨2025, 10, 27, by decide +kernel⟩
def authorityAreaDate : PlainDate := ⟨2026, 12, 15, by decide +kernel⟩
def privateTenancyStart : PlainDate := ⟨2026, 5, 1, by decide +kernel⟩
def ground4ALastDay : PlainDate := ⟨2026, 7, 30, by decide +kernel⟩
def administrationStart : PlainDate := ⟨2026, 12, 15, by decide +kernel⟩
def intendedEntryStart : PlainDate := ⟨2027, 9, 15, by decide +kernel⟩
def databaseRegulationsStart : PlainDate := ⟨2026, 12, 15, by decide +kernel⟩
def databaseRegulationsOtherStart : PlainDate := ⟨2027, 9, 15, by decide +kernel⟩
def rentIncreaseWeeks : Nat := 52
def section21TransitionMonths : Nat := 3
def section21OrdinaryMonths : Nat := 6
def section21PeriodicMonths : Nat := 4
def ground4AShortMonths : Nat := 2

/-- Schedules 1–3 to S.I. 2026/1231 and the matching entry and area
    tables in S.I. 2026/1246. -/
def regionalStarts : List RegionalStart := [
  ⟨.westMidlands, ⟨2026, 12, 15, by decide +kernel⟩, ⟨2027, 3, 15, by decide +kernel⟩, ["Birmingham City Council", "Coventry City Council", "Dudley Metropolitan Borough Council", "Herefordshire Council", "Sandwell Metropolitan Borough Council", "Shropshire Council", "Solihull Metropolitan Borough Council", "Staffordshire County Council", "Stoke-on-Trent City Council", "Telford and Wrekin Council", "Walsall Metropolitan Borough Council", "Warwickshire County Council", "Wolverhampton City Council", "Worcestershire County Council"]⟩,
  ⟨.eastOfEngland, ⟨2027, 1, 15, by decide +kernel⟩, ⟨2027, 4, 15, by decide +kernel⟩, ["Bedford Borough Council", "Cambridgeshire County Council", "Central Bedfordshire Council", "Essex County Council", "Hertfordshire County Council", "Luton Borough Council", "Norfolk County Council", "Peterborough City Council", "Southend-on-Sea City Council", "Suffolk County Council", "Thurrock Council"]⟩,
  ⟨.eastMidlands, ⟨2027, 2, 15, by decide +kernel⟩, ⟨2027, 5, 15, by decide +kernel⟩, ["Derby City Council", "Derbyshire County Council", "Leicester City Council", "Leicestershire County Council", "Lincolnshire County Council", "North Northamptonshire Council", "Nottingham City Council", "Nottinghamshire County Council", "Rutland County Council", "West Northamptonshire Council"]⟩,
  ⟨.southEast, ⟨2027, 3, 15, by decide +kernel⟩, ⟨2027, 6, 15, by decide +kernel⟩, ["Bracknell Forest Borough Council", "Brighton & Hove City Council", "Buckinghamshire Council", "East Sussex County Council", "Hampshire County Council", "Isle of Wight Council", "Kent County Council", "Medway Council", "Milton Keynes Council", "Oxfordshire County Council", "Portsmouth City Council", "Reading Borough Council", "Slough Borough Council", "Southampton City Council", "Surrey County Council", "West Berkshire Council", "West Sussex County Council", "the Royal Borough of Windsor and Maidenhead", "Wokingham Council"]⟩,
  ⟨.yorkshireAndHumber, ⟨2027, 4, 15, by decide +kernel⟩, ⟨2027, 7, 15, by decide +kernel⟩, ["Barnsley Metropolitan Borough Council", "Bradford City Council", "Calderdale Metropolitan Borough Council", "City of York Council", "Doncaster Metropolitan Borough Council", "East Riding of Yorkshire Council", "Kingston upon Hull City Council", "Kirklees Metropolitan Council", "Leeds City Council", "North East Lincolnshire Council", "North Lincolnshire Council", "North Yorkshire Council", "Rotherham Borough Council", "Sheffield City Council", "Wakefield Council"]⟩,
  ⟨.northWest, ⟨2027, 5, 15, by decide +kernel⟩, ⟨2027, 8, 15, by decide +kernel⟩, ["Blackburn with Darwen Borough Council", "Blackpool Borough Council", "Bolton Metropolitan Borough Council", "Bury Metropolitan Borough Council", "Cheshire East Borough Council", "Cheshire West and Chester Borough Council", "Cumberland Council", "Halton Borough Council", "Knowsley Metropolitan Borough Council", "Lancashire County Council", "Liverpool City Council", "Manchester City Council", "Oldham Metropolitan Borough Council", "Rochdale Borough Council", "St Helens Metropolitan Borough Council", "Salford City Council", "Sefton Metropolitan Borough Council", "Stockport Metropolitan Borough Council", "Tameside Metropolitan Borough Council", "Trafford Metropolitan Borough Council", "Warrington Borough Council", "Westmorland and Furness Council", "Wigan Metropolitan Borough Council", "Wirral Metropolitan Borough Council"]⟩,
  ⟨.northEast, ⟨2027, 6, 15, by decide +kernel⟩, ⟨2027, 9, 15, by decide +kernel⟩, ["Darlington Borough Council", "Durham County Council", "Gateshead Council", "Hartlepool Borough Council", "Middlesbrough Council", "Newcastle upon Tyne City Council", "North Tyneside Metropolitan Borough Council", "Northumberland County Council", "Redcar and Cleveland Borough Council", "South Tyneside Council", "Stockton-on-Tees Borough Council", "Sunderland City Metropolitan Borough Council"]⟩,
  ⟨.london, ⟨2027, 7, 15, by decide +kernel⟩, ⟨2027, 10, 15, by decide +kernel⟩, ["City of London", "Barking and Dagenham", "Barnet", "Bexley", "Brent", "Bromley", "Camden", "Croydon", "Ealing", "Enfield", "Greenwich", "Hackney", "Hammersmith and Fulham", "Haringey", "Harrow", "Havering", "Hillingdon", "Hounslow", "Islington", "Kensington and Chelsea", "Kingston upon Thames", "Lambeth", "Lewisham", "Merton", "Newham", "Redbridge", "Richmond upon Thames", "Southwark", "Sutton", "Tower Hamlets", "Waltham Forest", "Wandsworth", "Westminster"]⟩,
  ⟨.southWest, ⟨2027, 8, 15, by decide +kernel⟩, ⟨2027, 11, 15, by decide +kernel⟩, ["Bath & North East Somerset Council", "Bournemouth", "Christchurch and Poole Council", "Bristol City Council", "Cornwall Council", "Council of the Isles of Scilly", "Devon County Council", "Dorset Council", "Gloucestershire County Council", "North Somerset Council", "Plymouth City Council", "Somerset Council", "South Gloucestershire Council", "Swindon Borough Council", "Torbay Council", "Wiltshire Council"]⟩
]

def regulationsEntryDates : List (Region × PlainDate) := [
  (.westMidlands, ⟨2026, 12, 15, by decide +kernel⟩),
  (.eastOfEngland, ⟨2027, 1, 15, by decide +kernel⟩),
  (.eastMidlands, ⟨2027, 2, 15, by decide +kernel⟩),
  (.southEast, ⟨2027, 3, 15, by decide +kernel⟩),
  (.yorkshireAndHumber, ⟨2027, 4, 15, by decide +kernel⟩),
  (.northWest, ⟨2027, 5, 15, by decide +kernel⟩),
  (.northEast, ⟨2027, 6, 15, by decide +kernel⟩),
  (.london, ⟨2027, 7, 15, by decide +kernel⟩),
  (.southWest, ⟨2027, 8, 15, by decide +kernel⟩)
]

end UKLaw.RentersRightsSources
