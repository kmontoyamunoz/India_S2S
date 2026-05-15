* IND
	use "C:\Users\wb520054\WBG\SARDATALAB - Documents\Microsimulations\SM2026\IND\Oil prices\welfare_pds_food_hh_microsim", clear
	
	keep if year == 2023
	
	ren sh_food_welfare share_food
	replace share_food = . if welfare == .
	
	save "C:\Users\wb520054\OneDrive - WBG\02_SAR Stats Team\India_S2S_SP2023\Data\Stage 1\Cleaned\IND_food_share.dta", replace


use "C:\Users\wb520054\OneDrive - WBG\02_SAR Stats Team\India_S2S_SP2023\Data\Stage 1\Cleaned\HCES23_s2s", clear
destring hhid, replace
merge 1:1 hhid using "C:\Users\wb520054\OneDrive - WBG\02_SAR Stats Team\India_S2S_SP2023\Data\Stage 1\Cleaned\IND_food_share.dta", keepusing(share_food) nogen

save "C:\Users\wb520054\OneDrive - WBG\02_SAR Stats Team\India_S2S_SP2023\Data\Stage 1\Cleaned\HCES23_s2s_food.dta", replace

