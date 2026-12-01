// Hey! Listen! Update _maps\map_catalogue.txt with your new ruins!

/datum/map_template/ruin/jungle
	prefix = "_maps/RandomRuins/JungleRuins/"
	ruin_type = RUINTYPE_JUNGLE

/datum/map_template/ruin/jungle/syndicate
	name = "Jungle ICW-era Bunker"
	id = "syndicatebunkerjungle"
	description = "An ICW-era nuclear bunker formerly operated by the Gorlex Marauders, now inhabited by the Ramzi Clique."
	suffix = "jungle_syndicate.dmm"
	ruin_tags = list(RUIN_TAG_MEDIUM_COMBAT, RUIN_TAG_MEDIUM_LOOT, RUIN_TAG_LIVEABLE)

/datum/map_template/ruin/jungle/swampfever
	name = "Raided SRM Bog"
	id = "swampfever"
	description = "A raided SRM compound overtaken by a large number of hermits. They Ate Them."
	suffix = "jungle_swampfever.dmm"
	ruin_tags = list(RUIN_TAG_MEDIUM_LOOT, RUIN_TAG_LIVEABLE)

/datum/map_template/ruin/jungle/cybersun_depot
	name = "Abandoned Cybersun Depot"
	id = "cybersun_depot"
	description = "An ICW-era Cybersun resupply post and fuelling station used to great effect by the Gorlex Marauders, until it was abandoned towards the end of the war. The Ramzi Clique have since moved back in, fully intent on using the site to prey on shipping... just as soon as they finish retaking its warehouses."
	suffix = "jungle_cybersun_depot.dmm"
	ruin_tags = list(RUIN_TAG_HARD_COMBAT, RUIN_TAG_MAJOR_LOOT, RUIN_TAG_HAZARDOUS, RUIN_TAG_LIVEABLE)

/datum/map_template/ruin/jungle/cavecrew
	name = "Frontiersmen Cave"
	id = "cavecrew"
	description = "A frontiersmen base, hidden within a cave. They don't seem friendly"
	suffix = "jungle_cavecrew.dmm"
	ruin_tags = list(RUIN_TAG_MEDIUM_COMBAT, RUIN_TAG_HAZARDOUS, RUIN_TAG_LIVEABLE, RUIN_TAG_MAJOR_LOOT)

/datum/map_template/ruin/jungle/serene_hunts
	name = "Serene Hunts"
	id = "serene-hunts"
	description = "Serene Outdoor's premier hunting resort and outlet. Well, it was until all the animals got out anyways."
	suffix = "jungle_serene_hunts.dmm"
	ruin_tags = list(RUIN_TAG_BOSS_COMBAT, RUIN_TAG_MEDIUM_LOOT, RUIN_TAG_LIVEABLE, RUIN_TAG_HAZARDOUS)

/datum/map_template/ruin/jungle/bighole
	name = "Big Hole"
	id = "bighole"
	placement_weight = 0
	description = "A massive CLIP-LAND borehole in the jungle, researching & sampling the mineral wealth of the planet."
	suffix = "jungle_bighole.dmm"
	ruin_tags = list(RUIN_TAG_NO_COMBAT, RUIN_TAG_LIVEABLE, RUIN_TAG_MEDIUM_LOOT)

/datum/map_template/ruin/jungle/bighole_frontiersmen
	name = "Frontiersmen Occupied Big Hole"
	id = "bigholefrontie"
	description = "A massive CLIP-LAND borehole in the jungle, that's been raided by the New Frontiersmen."
	suffix = "jungle_bighole_frontiersmen.dmm"
	ruin_tags = list(RUIN_TAG_MEDIUM_COMBAT, RUIN_TAG_HAZARDOUS, RUIN_TAG_LIVEABLE, RUIN_TAG_MAJOR_LOOT)

/datum/map_template/ruin/jungle/depot
	name = "N&S Supply Depot"
	id = "supply-depot"
	description = "A war-era supply depot, now solely inhabiated by robots."
	suffix = "jungle_depot.dmm"
	ruin_tags = list(RUIN_TAG_MEDIUM_COMBAT, RUIN_TAG_MEDIUM_LOOT, RUIN_TAG_LIVEABLE, RUIN_TAG_HAZARDOUS)
