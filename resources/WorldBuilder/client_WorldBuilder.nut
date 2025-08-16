/*
	Developed by: Retrok
*/
enum COURSE
{
 UP,
 DOWN,
 FRONT,
 BACK,
 RIGHT,
 LEFT,
};

local vobDrawList = {};

local vobList = [
["CASSA_NOBLESSA.MDS",3],
["BOOK_MAGIC_DYN.MDS",3],
["BOOK_NW_CITY_CUPBOARD_DYN.MDS",3],
["BOOK_NW_CITY_DYN_CORNER.MDS",3],
["BOOK_RUSTY.MDS",3],
["DOOR_DREHSTEIN.MDS",3],
["EINPFLANZEN_1.MDS",3],
["FALLTUERE_FINAL.MDS",3],
["FASS_01.ASC",3],
["FASS_02.ASC",3],
["FASSWAAGE_FINAL.MDS",3],
["FISCHEN_1.MDS",3],
["FISCHERNETZ_FINAL.MDS",3],
["FISCHGRILLEN_FINAL.MDS",3],
["FISCHHACKEN_1.MDS",3],
["FISCHKRAN_FINAL.MDS",3],
["FISCHNETZHOCHZIEHEN_FINAL.MDS",3],
["FISCHSCHNEIDEN_1.ASC",3],
["FISCHSCHUPPEN_1.ASC",3],
["FISHCATCHBIG_1.ASC",3],
["FISHCATCHBIG_2.ASC",3],
["FISHCATCHSMALL_1.ASC",3],
["FISHCLEANERSMALL_1.ASC",3],
["FLUTE_1.ASC",3],
["FOLTERDUMMY_FINAL.MDS",3],
["PUTZEN_01.ASC",3],
["GERBEN_1.ASC",3],
["GEWICHTHEBEN_1.ASC",3],
["GRAVE_ORCOBERST_FULL1.MDS",3],
["GRAVE_ORCOBERST_FULL2.MDS",3],
["GRAVE_ORCOBERST_FULL3.MDS",3],
["GRAVE_ORCOBERST_FULL4.MDS",3],
["HAMMOCK_FINAL.MDS",3],
["HAMMOCK_FINAL_1.MDS",3],
["HAMMOCK_FINAL_2.MDS",3],
["HAMMOCK_FINAL_3.MDS",3],
["HOLZHACKEN_1.ASC",3],
["HOLZSPALTEN_1.ASC",3],
["HEBEN_FINAL.MDS",3],
["JONGLIEREN_APFEL.MDS",3],
["JONGLIEREN_FACKEL.MDS",3],
["KANONE_FINAL.MDS",3],
["KELTER_FINAL.MDS",3],
["KERZENMACHEN_FINAL.MDS",3],
["KNOWLEDGE_FINAL.MDS",3],
["RITUAL_FINAL.MDS",3],
["KOCHEN_01.ASC",3],
["KOCHEN_02.ASC",3],
["SALZ_STREUEN_01.ASC",3],
["STREUEN_01.ASC",3],
["BENCH_FASS.ASC",3],
["BENCH_NW_CITY_02_KOLONIALSOFA_01.ASC",3],
["BENCH_NW_CITY_02_KOLONIALStuhl_01.ASC",3],
["BENCH_STONEGREY.ASC",3],
["BENCH_STONE.ASC",3],
["FASSBANK.ASC",3],
["BENCH_SCHEISSEIMER.ASC",3],
["KRAN_FINAL.MDS",3],
["KSPALTER_1.ASC",3],
["LAB_FINAL.MDS",3],
["LIEGESTUETZEN_1.ASC",3],
["LIEGESTUETZEN_2.ASC",3],
["MASKEGIESEN_FINAL.MDS",3],
["MILLSTONE_FINAL.MDS",3],
["MOERSER_1.ASC",3],
["PRANGER_FOLTER.MDS",3],
["RAUCHSCHRANK_FINALCHICK.MDS",3],
["RELIEFABDRUCK_1.ASC",3],
["ROPEWAY_OW.MDS",3],
["SAFTPRESSE_FINAL.MDS",3],
["ORCPRIESTGRAVE_HOR.MDS",3],
["SALTGRINDER_FINAL.MDS",3],
["TREASURE_SALT.ASC",3],
["SALZMUEHLE_FINAL.MDS",3],
["SCHNAPSBRENNEN_A.MDS",3],
["SCHRANK_SARG.MDS",3],
["SCHRANK_FOLTER.MDS",3],
["SCHRANK_FINALB.MDS",3],
["SCHRANK_FINAL.MDS",3],
["SCHREIBEN_1.ASC",3],
["SEILKLETTERN_1.ASC",3],
["SEILTANZEN_1.ASC",3],
["SKELCOOK_DLZ.MDS",3],
["SKULPTUR_1.ASC",3],
["VOODUUTISCH_FINAL.MDS",3],


["DREXEL_FINAL.MDS",3],
["ESPRESSO_FINAL.MDS",3],
["BOOZEBURNER_FINAL.MDS",3],
["BROTBACKEN_FINAL.MDS",3],
["CRANE_FINAL.MDS",3],
["FISHCRANE_FINAL.MDS",3],
["BELLOW_MINE.MDS",3],
["BACKOFEN_FINAL.MDS",3],
["BARBQ_FLAM.MDS",3],
["WERKBANK_DB.MDS",3],
["PILLAR_7M.MDS",3],
["INNOS_BELIAR_ALTAR3.ASC",3],
["BENCH_THRONE.MDS",3],
["SEILFALLE_FINAL.MDS",3],
["THRONE_BIG.MDS",3],
["THRONE_NW_CITY_03.ASC",3],
["THRONE_NW_CITY_02.ASC",3],
["THRONE_NW_CITY_01.ASC",3],
["OMELETT_01.MDS",3],
["ZIEHBRUNNEN_BODY.MDS",3],
["PFANNE_FINAL.MDS",3],
["FIREPLACE_HIGH2.MDS",3],
["BARBQ_GOBLIN.MDS",3],
["FIREPLACE_GROUND2.MDS",3],
["INNOS_BELIAR_ADDON_01.ASC",3],
["INNOS_NW_MISC_01.ASC",3],
["BSFIRE01_ERZWEAPON.MDS",3],
["ROPEWAY_OW.ASC",3],
["BARBQ_SCAV.MDS",3],
["BARBQ_NW_MISC_SHEEP_01.MDS",3],
["BOOK_BLUE.MDS",3],
["BSANVIL_OC.MDS",3],
["BSCOOL_OC.MDS",3],
["BSFIRE_OC..MDS",3],
["BSSHARP_OC.MDS",3],
["SMOKE_WATERPIPE.MDS",3],
["PAN_OC.MDS",3],
["GRAVE_ORC_1.MDS",3],
["GRAVE_ORC_2.MDS",3],
["GRAVE_ORC_3.MDS",3],
["GRAVE_ORC_4.MDS",3],
["LEVER_1_OC.MDS",3],
["TOUCHPLATE_SEQ_STONE_KEY_01.MDS",3],
["DREHORGEL_FINAL.MDS",3],
["TOUCHPLATE_TOTENKOPF.MDS",3],
["TOUCHPLATE_SEQ_STONE_SUN_01.MDS",3],
["TOUCHPLATE_SEQ_STONE_TRAP_01.MDS",3],
["TOUCHPLATE_STONE.MDS",3],
["TURNSWITCH_BLOCK.MDS",3],
["CHESTBIG_MUMIE.MDS",3],
["BEDHIGH_FOLTER.MDS",5],
["BSFIRE_FOLTER.MDS",5],
["THRONE_FOLTERBLUT.MDS",3],
["VWHEEL_FOLTER.MDS",3],
["VWHEEL_FOLTER_HINTEN.MDS",3],
["VWHEEL_FOLTER_VORNE.MDS",3],
["CHESTBIG_OCCHESTMEDIUM.MDS",3],
["CHESTBIG_ADD_STONE_LOCKED.MDS",3],
["CHESTBIG_ADD_STONE_OPEN.MDS",3],
["CHESTBIG_NW_NORMAL_LOCKED.MDS",3],
["CHESTBIG_NW_NORMAL_OPEN.MDS",3],
["CHESTBIG_NW_RICH_LOCKED.MDS",3],
["CHESTBIG_NW_RICH_OPEN.MDS",3],
["CHESTBIG_OCCHESTLARGE.MDS",3],
["CHESTBIG_OCCHESTLARGELOCKED.MDS",3],
["CHESTBIG_OCCHESTMEDIUMLOCKED.MDS",3],
["CHESTBIG_OCCRATELARGE.MDS",3],
["CHESTBIG_OCCRATELARGELOCKED.MDS",3],
["CHESTSMALL_NW_POOR_LOCKED.MDS",3],
["CHESTSMALL_NW_POOR_OPEN.MDS",3],
["CHESTSMALL_OCCHESTSMALL.MDS",3],
["CHESTSMALL_OCCHESTSMALLLOCKED.MDS",3],
["CHESTSMALL_OCCRATESMALL.MDS",3],
["CHESTSMALL_OCCRATESMALLLOCKED.MDS",3],
["CHESTBIG_NW_SARG_LOCKED.MDS",3],
["DOOR_NW_CITY_01.MDS",5],
["DOOR_BRONCE.MDS",5],
["DOOR_NW_DRAGONISLE_01.MDS",5],
["DOOR_NW_DRAGONISLE_02.MDS",5],
["DOOR_NW_NORMAL_01.MDS",5],
["DOOR_NW_POOR_01.MDS",5],
["DOOR_NW_DRAGONISLE_02.MDS",5],
["DOOR_NW_DRAGONISLE_02.MDS",5],
["DOOR_NW_RICH_01.MDS",5],
["DOOR_WOODEN.MDS",5],
["DOOR_SECRET_01.MDS",5],
["DOOR_GITTER.MDS",5],
["DOOR_NW_POOR_01_STAKET.MDS",5],
["DOOR_YGGDRASIL_SOLO.MDS",5],
["LADDER_9_RANKE.ASC",6],
["LADDER_9_A_GESTRUEPP_VK.ASC",6],
["LADDER_4_HOLZSTAMM.ASC",6],
["LADDER_2.ASC",6],
["LADDER_3.ASC",6],
["LADDER_4.ASC",6],
["LADDER_5.ASC",6],
["LADDER_6.ASC",6],
["LADDER_7.ASC",6],
["LADDER_8.ASC",6],
["LADDER_9.ASC",6],
["LADDER_10.ASC",6],


["ADDON_MISC_BOHLEN_01.3DS",2],
["ADDON_MISC_FLAGMAST_01.3DS",1],
["NW_MISC_DECO_INNOS_LARGE_01.3DS",3],
["ADDON_MISC_HOLZBOCK.3DS",1],
["ADDON_MISC_HOLZSTUETZEN_01.3DS",1],
["ADDON_MISC_HOLZWAND_01.3DS",1],
["ADDON_MISC_HOLZWAND_02.3DS",1],
["ADDON_MISC_WOODPILLAR_L01.3DS",1],
["ADDON_MISC_WOODPILLAR_L02.3DS",1],
["ADDON_MISC_WOODPILLAR_L03.3DS",1],
["ADDON_MISC_WOODPILLAR_L04.3DS",1],
["ADDON_MISC_WOODPILLAR_M01.3DS",1],
["ADDON_MISC_WOODPILLAR_M02.3DS",1],
["ADDON_MISC_WOODPILLAR_M03.3DS",1],
["ADDON_MISC_WOODPILLAR_M04.3DS",1],
["BEAM_G.3DS",1],
["BEAM_ML.3DS",1],
["BEAM_MS.3DS",1],
["BEAM_T.3DS",1],
["MIN_LOB_HANDRAIL_1.3DS",1],
["MIN_LOB_HANDRAIL_2.3DS",1],
["MIN_LOB_HANDRAIL_3.3DS",1],
["MIN_LOB_PLANKS_2X3M.3DS",1],
["MIN_LOB_PLANKS_2X4M.3DS",1],
["MIN_LOB_PLANKS_2X5M.3DS",1],
["MIN_LOB_PLANKS_3X11M.3DS",1],
["MIN_LOB_PLANKS_3X7M.3DS",1],
["NC_LOB_HOUSEPLANKS.3DS",1],
["NC_LOB_LOG1.3DS",1],
["NC_LOB_LOG2.3DS",1],
["NC_LOB_LOG3.3DS",1],
["NC_PLANKS_V01.3DS",1],
["NW_CITY_BEAM_01.3DS",1],
["NW_CITY_BEAMS_01.3DS",1],
["NW_CITY_BEAMS_02.3DS",1],
["NW_CITY_BEAMS_BOWS_01.3DS",1],
["NW_CITY_BEAMS_FARM_01.3DS",1],
["NW_CITY_BEAMS_FARM_02.3DS",1],
["NW_CITY_BEAMS_MIXSHOP_01.3DS",1],
["NW_CITY_BEAMS_PUB_01.3DS",1],
["NW_CITY_BEAMS_SMITH_01.3DS",1],
["NW_MISC_BOARDS_01A.3DS",1],
["NW_MISC_BOARDS_01B.3DS",1],
["NW_MISC_BOARDS_01C.3DS",1],
["NW_MISC_BOARDS_02A.3DS",1],
["NW_MISC_BOARDS_02B.3DS",1],
["NW_MISC_BOARDS_02C.3DS",1],
["NW_NATURE_WOODPIECE_01.3DS",1],
["OC_BARONSLEDGE_V1.3DS",1],
["OC_DUNGEON_PLANKS.3DS",1],
["OC_LOB_PLANK_INDOOR.3DS",1],
["OC_LOB_PLANK_INDOOR_BIG.3DS",1],
["OC_LOB_PLANK_INDOOR_LARGE.3DS",1],
["OC_LOB_PLANKBROKEN_SMALL.3DS",1],
["OC_LOB_PLANKBROKEN_SMALL2.3DS",1],
["OC_MOB_BRAKER.3DS",1],
["OC_STABLE_PLANKS.3DS",1],
["ORC_PLANKS_2X3M.3DS",1],
["ORC_SQUAREPLANKS_2X3M.3DS",1],
["OW_LOB_FENCE_V1.3DS",1],
["OW_LOB_FENCE_V2.3DS",1],
["OW_LOB_FENCE_V3.3DS",1],
["OW_LOB_WOODPLANKS_V1.3DS",1],
["OW_LOB_WOODPLANKS_V2.3DS",1],
["OW_LOB_WOODPLANKS_V3.3DS",1],
["OW_LOB_WOODPLANKS_V4.3DS",1],
["OW_LOB_WOODPLANKS_V5.3DS",1],
["OW_MISC_BURNED_PLANK_01.3DS",1],
["OW_MISC_BURNED_POLE_01.3DS",1],
["OW_MISC_BURNED_WALL_01.3DS",1],
["OW_MISC_BURNED_WALL_02.3DS",1],
["OW_MISC_BURNED_WALL_03.3DS",1],
["OW_MISC_BURNEDHUT_01.3DS",1],
["OW_ORETRAIL_PLANK_V01.3DS",1],
["OW_ORETRAIL_PLANK_V02.3DS",1],
["OW_PALISSADE.3DS",1],
["OW_TROLLPALISSADE.3DS",1],
["OW_TUNNELCOVER.3DS",1],
["PC_LOB_LOG1.3DS",1],
["PC_LOB_LOG2.3DS",1],
["AW_CRATE_01.3DS",1],
["AW_CRATEPILE_01.3DS",1],
["DT_FIREPLACE_V1.3DS",1],
["EVT_CORNERROOMS_WHEELWALL_01.3DS",1],
["EVT_CORNERROOMS_LIFTGATEWALL_01.3DS",1],
["EVT_GATEROOM_WHEEL_01.3DS",1],
["EVT_GATEROOM_WHEEL_02.3DS",1],
["EVT_MAINHALL_DOOR_CLAW_LEFT_01.3DS",5],
["EVT_MAINHALL_DOOR_CLAW_RIGHT_01.3DS",5],
["EVT_MAINHALL_DOOR_LEFT_01.3DS",5],
["EVT_MAINHALL_DOOR_RIGHT_01.3DS",5],
["EVT_MAINHALL_RING_LEFT_01.3DS",5],
["EVT_MAINHALL_RING_RIGHT_01.3DS",5],
["EVT_SPAWN_01.3DS",1],
["NW_CAVEWEBS_V201.3DS",1],
["NW_EVT_CEMENTARYCOFFIN_01.3DS",1],
["NW_DRAGONISLE_TORTURE_05.3DS",1],
["NW_EVT_CEMENTARYSTEP_01.3DS",1],
["NW_EVT_MONASTERYWALL_01.3DS",1],
["NW_HARBOUR_BARREL_01.3DS",1],
["NW_HARBOUR_BARRELGROUP_01.3DS",1],
["NW_HARBOUR_BARRELGROUP_02.3DS",1],
["NW_DRAGONISLE_TORTURE_01.3DS",1],
["NW_DRAGONISLE_TORTURE_02.3DS",1],
["NW_DRAGONISLE_TORTURE_03.3DS",1],
["NW_DRAGONISLE_TORTURE_04.3DS",1],
["NW_HARBOUR_CANON_01.3DS",1],
["NW_HARBOUR_CANONBALLS_01.3DS",1],
["NW_HARBOUR_CANONBALLS_02.3DS",1],
["NW_MISC_DUMPTRUCK_01.3DS",1],
["NW_MISC_FIELDGRAVE_01.3DS",1],
["NW_MISC_FIREPLACE_01.3DS",1],
["NW_MISC_GRAVESTONE_01.3DS",1],
["NW_MISC_GRAVESTONE_02.3DS",1],
["NW_MISC_HANGROPE.3DS",1],
["NW_MISC_INNOS_GROUND_01.3DS",1],
["NW_MISC_SPIDERWEBS_01.3DS",1],
["NW_MISC_STRAW_01.3DS",1],
["NW_MISC_STRAW_02.3DS",1],
["NW_MISC_STRAW_GROUP_01.3DS",1],
["NW_MISC_TREASURE_01.3DS",1],
["OC_CHICKENSTICK_V02.3DS",1],
["OC_CHICKENSTICK_V01.3DS",1],
["OC_CHIMNEY_V1.3DS",1],
["OC_CHIMNEY_V2.3DS",1],
["OC_FIREWOOD_V1.3DS",1],
["OC_FIREWOOD_V3.3DS",1],
["OC_GARBAGE_V1.3DS",1],
["OC_LEATHERSTAND_V01.3DS",1],
["OC_KITCHENSTUFF_V01.3DS",1],
["OC_LOB_BOWTRAIN.3DS",1],
["OC_LOB_FLAG_SMALL.3DS",1],
["OC_LOB_WASTER.3DS",1],
["OC_SACK_V01.3DS",1],
["OC_SACK_V02.3DS",1],
["OC_SACK_V03.3DS",1],
["OC_SAECKE_02.3DS",1],
["OC_SAECKE_01.3DS",1],
["OC_WELL_V1.3DS",1],
["OM_OREBOX_01.3DS",1],
["ORC_BROKENCART.3DS",1],
["ORC_E_WALL.3DS",1],
["ORC_E_WALL_02.3DS",1],
["ORC_MASTERTHRONE.3DS",1],
["OW_FOCUS_V02.3DS",1],
["OW_ORC_STANDART_01.3DS",1],
["OW_ORCS_TOTEM_01_200P.3DS",1],
["OW_ORCS_TOTEM_02_1000P.3DS",1],
["OW_PALISSADE.3DS",1],
["OW_TROLLPALISSADE.3DS",1],
["TPL_MAGICDOOR_V01.3DS",1],
["DT_2ND_FLOOR_GEWOELBE.3DS",1],
["DT_3RD_FLOOR_GEWOELBE.3DS",1],
["DT_BOOKSHELF_V1.3DS",1],
["MIN_LOB_COVER_4X7M.3DS",1],
["MIN_LOB_MELTER.3DS",1],
["MIN_LOB_SOLDIERSHUT.3DS",1],
["NC_OREHEAP.3DS",1],
["NC_OREHEAP_PFX.3DS",1],
["NW_CITY_GALLOWS_01.3DS",1],
["NW_CITY_SHIP_01.3DS",1],
["NW_HARBOUR_SMALL_BOAT_01.3DS",1],
["NW_HARBOUR_SMALL_BOAT_02.3DS",1],
["NW_HARBOUR_SMALL_BOAT_03.3DS",1],
["NW_MISC_BIG_TENT_430P.3DS",1],
["OC_OLDSAWHOUSE_V1.3DS",1],
["OM_OREHEAP_SMALL_01.3DS",1],
["ORC_TOWER_V01.3DS",1],
["OW_BROKENHUT.3DS",1],
["OW_FOCUSPLATTFORM.3DS",1],
["OW_LONEHUT.3DS",1],
["OW_LOOKOUT.3DS",1],
["OW_MISC_TENT_01.3DS",1],
["OW_O_LAKEHUT.3DS",1],
["OW_ORCTENT_LARGE_01.3DS",1],
["OW_ORCTENT_SMALL_01.3DS",1],
["OW_ORETRAIL_PLANK_V02.3DS",1],
["OW_ORETRAIL_PLANK_V01.3DS",1],
["OW_PLANKHUTII.3DS",1],
["W_SHIPWRECK_BUG.3DS",1],
["OW_SHIPWRECK_TAIL.3DS",1],
["OW_TUNNELCOVER.3DS",1],
["ADDON_DUNGEON_SCROLLS_01.3DS",1],
["ADDON_DUNGEON_SCROLLS_02.3DS",1],
["ADDON_DUNGEON_SCROLLS_03.3DS",1],
["ADDON_DUNGEON_SHELF_01.3DS",1],
["ADDON_DUNGEON_SHELF_02.3DS",1],
["ADDON_DUNGEON_SHELF_03.3DS",1],
["DT_2ND_FLOOR_BANNKREIS.3DS",1],
["DT_2ND_FLOOR_BANNKREIS_02.3DS",1],
["DT_BED_V1.3DS",1],
["DT_CARPET_ROUND_01.3DS",1],
["DT_BOOKSHELF_V2.3DS",1],
["DT_BOOKS_01.3DS",1],
["DT_CHAINBOX.3DS",1],
["DT_CRATE_V1.3DS",1],
["DT_CRATE_V2.3DS",1],
["DT_FIREPLACE_V1.3DS",1],
["DT_FIREPLACE_V2.3DS",1],
["DT_SHELF_V1.3DS",1],
["DT_SHELF_V1.3DS",1],
["DT_TABLE_01.3DS",1],
["NC_LOB_TABLE1.3DS",1],
["NC_LOB_TABLE2.3DS",1],
["NW_CITY_BOOKSHELF_01.3DS",1],
["NW_CITY_CARPET_01.3DS",1],
["NW_CITY_CARPET_02.3DS",1],
["NW_CITY_CARPET_03.3DS",1],
["NW_CITY_CUPBOARD_POOR_01.3DS",1],
["NW_CITY_CUPBOARD_RICH_01.3DS",1],
["NW_CITY_CUPBOARD_RICH_02.3DS",1],
["NW_CITY_DECO_PICTURE_01.3DS",1],
["NW_CITY_DECO_PICTURE_02.3DS",1],
["NW_CITY_DECO_SHADOWHEAD_01.3DS",1],
["NW_CITY_DECO_SHIELD_01.3DS",1],
["NW_CITY_DECO_SHIELD_02.3DS",1],
["NW_CITY_DECO_SWORDFISH_01.3DS",1],
["NW_CITY_DECO_TROLLHEAD_01.3DS",1],
["NW_CITY_DECO_WOLFHEAD_01.3DS",1],
["NW_CITY_FIREPLACE_LARGE_01.3DS",1],
["NW_CITY_FIREPLACE_LARGE_011.3DS",1],
["NW_CITY_FIREPLACE_NORMAL_01.3DS",1],
["NW_CITY_FIREPLACE_NORMAL_011.3DS",1],
["NW_CITY_FLOWERPOT_01.3DS",1],
["NW_CITY_MAP_WAR_CLOSED_01.3DS",1],
["NW_CITY_TABLE_RICH_01.3DS",1],
["NW_CITY_TABLE_RICH_02.3DS",1],
["NW_CITY_TABLE_WAR_01.3DS",1],
["NW_CITY_WEAPON_BAG_01.3DS",1],
["NW_CITY_WEAPON_BARREL_01.3DS",1],
["NW_MISC_HARPIE_STANDY.3DS",1],
["NW_MISC_HUMAN_STANDY.3DS",1],
["NW_MONASTERY_ALTAR_01.3DS",1],
["OC_PICTURE_V2.3DS",1],
["OC_PICTURE_V1.3DS",1],
["OC_WEAPON_SHELF_NEW_V1.3DS",1],
["OC_WEAPON_SHELF_NEW_V2.3DS",1],
["OC_WEAPON_SHELF_OLD_V1.3DS",1],
["OC_WEAPON_SHELF_OLD_V2.3DS",1],
["OC_WEAPON_WALLARMOR.3DS",1],
["DT_LIGHTER_PENTAGRAMM.3DS",1],
["DT_TORCH_V1.3DS",1],
["NC_LOB_LIGHTER.3DS",1],
["NW_CITY_CANDLE_01.3DS",1],
["OC_BIGLIGHTER_01.3DS",1],
["OC_DECORATE_V5.3DS",1],
["OC_LOB_LIGHTER_HUGE3.3DS",1],
["OC_LOB_TORCHHOLDER_FILLED.3DS",1],
["ORC_E_COLUMN.3DS",1],
["ORC_FIREPLACE_V1.3DS",1],
["ORC_FIREPLACE_V2.3DS",1],
["ORC_FIREPLACE_V3.3DS",1],
["ORC_FIREPLACE_V4.3DS",1],
["ORC_FIREPLACE_V5.3DS",1],
["ORC_FIREPLACE_V6.3DS",1],
["ORC_STANDING_LAMP.3DS",1],
["ORC_STANDING_LAMP_LARGE.3DS",1],
["ORC_WALL_FIRE_01.3DS",1],
["ORC_WALL_FIRE_02.3DS",1],
["OW_FOCUS_V01.3DS",1],
["OW_MAGICSTAFF_01.3DS",1],
["OW_MISC_WALL_TORCH_01.3DS",1],
["PC_CRYSTALLIGHT_02.3DS",1],
["PC_LOB_FIREBOWL.3DS",1],
["TPL_LIGHTER_V1.3DS",1],
["TPL_LIGHTER_V2.3DS",1],


];

class WorldBuilder {
	tick = getTickCount();
	moveTick = getTickCount();
	preview = Vob("");
	timerhelp = null;
	isOpen = false;
	isOpenHelp = false;
	main = null;
	helpText = null;
	listObject = null;
	nearbyObject = null;
	speed = 50;
	begin = 0;
	scrollList = 0;
	camMode = 1;
	isPressedStripe = false;
	selectedId = -1;
	activeFloor = false;
	listObjectVisible = true;
	nearbyObjectVisible = true;
	constructor(){
		GUI()
	}
	
	function GUI(){
		guiValidate.registerMenu("WORLDBUILDER",this)
		
		main = [
			Draw(0.5 * PPI(),(0 +(2.25*0)) * PPI(),"POZYCJA:"),
			Draw(7 * PPI(),(0 +(2.25*0)) * PPI(),"X = 0, Y = 0, Z = 0"),
			
			Draw(0.5 * PPI(),(0 +(2.25*1)) * PPI(),"ROTACJA:"),
			Draw(7 * PPI(),(0 +(2.25*1)) * PPI(),"X = 0, Y = 0, Z = 0"),
			
			Draw(0.5 * PPI(),(0 +(2.25*2)) * PPI(),"OBIEKT:"),
			Draw(7 * PPI(),(0 +(2.25*2)) * PPI(),"NULL.3DS"),
			
			Draw(0.5 * PPI(),(0 +(2.25*3)) * PPI(),"STATIC:"),
			Draw(7 * PPI(),(0 +(2.25*3)) * PPI(),"NIE"),
			
			Draw(0.5 * PPI(),(0 +(2.25*4)) * PPI(),"DYNAMIC:"),
			Draw(7 * PPI(),(0 +(2.25*4)) * PPI(),"NIE"),
			
			Draw(0.5 * PPI(),(0 +(2.25*5)) * PPI(),"FLOOR:"),
			Draw(7 * PPI(),(0 +(2.25*5)) * PPI(),"NIE"),
			
			Draw(0.5 * PPI(),(0 +(2.25*7)) * PPI(),"ILOŒÆ OBIEKTÓW:"),
			Draw(11.5 * PPI(),(0 +(2.25*7)) * PPI(),"0"),
			
			Draw(0.5 * PPI(),(0 +(2.25*8)) * PPI(),"SZYBKOŒÆ PORUSZANIA:"),
			Draw(15.5 * PPI(),(0 +(2.25*8)) * PPI(),"50"),
			
			Draw(0.5 * PPI(),(0 +(2.25*12)) * PPI(),"Poruszanie obiektu: W,A,S,D | Obracanie obiektu: NUM8,NUM2,NUM4,NUM6"),
			Draw(0.5 * PPI(),(0 +(2.25*13)) * PPI(),"Dodawanie obiektu: Enter | Usuwanie ostatniego dodanego obiektu: Delete/del"),
			Draw(0.5 * PPI(),(0 +(2.25*14)) * PPI(),"Strza³ki lewo/prawo: zmiana obiektu | Strza³ki góra/dó³: prêdkoœæ poruszania obiektu"),
			Draw(0.5 * PPI(),(0 +(2.25*15)) * PPI(),"Wyczyszczenie rotacji: Home | Zmiana na obiekt statyczny,dynamiczny,pod³oga: 1,2,3"),
			Draw(0.5 * PPI(),(0 +(2.25*16)) * PPI(),"Obiekt góra/dó³: K,M | Obiekt lewo/prawo: Q,E"),
			Draw(0.5 * PPI(),(0 +(2.25*17)) * PPI(),"Ukryj/poka¿ liste obiektów: 4 | Ukryj/poka¿ liste najbli¿szych obiektów: 5"),
			Draw(0.5 * PPI(),(0 +(2.25*18)) * PPI(),"Komenda: /removeobj ID_OBIEKTU - Usuniêcie obiektu po id z bazy danych"),

		];
		
		helpText = Draw(0.5 * PPI(),(0 +(2.25*10)) * PPI(),"P - POMOC | ESC - ZAMKNIJ");
		helpText.color.set(255,0,0);
		for(local i = 0; i < main.len(); i++){
			if(i % 2 == 0)
				main[i].color.set(237, 189, 17);
		}
		
		listObject = [
			Texture(63 * PPI(),0.5 * PPI(),21 * PPI(),30 * PPI(),"info_window.TGA"),
			Draw(69.5 * PPI(),1 * PPI(),"Lista obiektów"),
			MyStripe(82* PPI(), 3.75 * PPI(), 1.5 * PPI(), 23.7 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),	//[7]
			MyButton2(82 * PPI(),2.15 * PPI(),1.5 * PPI(),1.5 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(82 * PPI(),27.5 * PPI(),1.5 * PPI(),1.5 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),			
		];

		nearbyObject = [
			Texture(63 * PPI(),(31+0.5) * PPI(),21 * PPI(),30 * PPI(),"info_window.TGA"),
			Draw(69.5 * PPI(),(31+1) * PPI(),"Najbli¿sze obiekty"),
			MyStripe(82* PPI(), (31+3.75) * PPI(), 1.5 * PPI(), 23.7 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),	//[7]
			MyButton2(82 * PPI(),(31+2.15) * PPI(),1.5 * PPI(),1.5 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(82 * PPI(),(31+27.5) * PPI(),1.5 * PPI(),1.5 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),			
		];		
	}
	
	function showHelp(val){
		isOpenHelp = val;
		
		if(val){
			if(worldBuilder.timerhelp != null){
				killTimer(worldBuilder.timerhelp);
				worldBuilder.timerhelp = null;
			}
		
			worldBuilder.timerhelp = setTimer(function(){
				worldBuilder.showHelp(false)
				worldBuilder.timerhelp = null;
			}, 10000, 1);			
		}else{
			if(worldBuilder.timerhelp != null){
				killTimer(worldBuilder.timerhelp);
				worldBuilder.timerhelp = null;
			}		
		}
		
		for(local i = 16; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(val);
			}else{
				main[i].visible = val;
			}
		}
	}
	
	function fillObjectList(){
		foreach(id,data in vobList){
			local makedraw = Draw(0,0,data[0]);
			//print(data);
			makedraw.setScale(0.88,0.8);
			if(!(id in vobDrawList)){
				vobDrawList[id] <- {
					id = id,
					text = makedraw,
				};
			}
		}
	}
	
	function showObjectList(){
		local count = 0;
		foreach(id, data in vobDrawList){
			if(id >= begin){
				if(count <= 13){
					//show
					local windowPos = listObject[0].getPosition();
					
					windowPos.x += 1*PPI();
					windowPos.y += (1.75 * count) * PPI();
					
					data.text.setPosition(windowPos.x, windowPos.y + (3*PPI()));
					data.text.visible = true;
					data.text.top();
				}else{
					//hide
					data.text.visible = false;
				}
				count++;			
			}else{
				//hide
				data.text.visible = false;
			}
		}
	}

	function scrollObjectList(value){
		local len = vobDrawList.len() - 13;
		
		if(value == begin)
			return;
		
		if (len < 0) len = 0;
		
		begin = value;

		if(begin < 0){
			begin = 0;
		}else if(begin > len){
			begin = len;
		}
		
		worldBuilder.showObjectList();	
	}
	
	function updateBegin(){
		local rpos = listObject[2].getSliderPosition();
		local size = listObject[2].getSize();
		local pos = listObject[2].getPosition(); 

		local pt = ceil(((rpos[1]-pos[1])-2*PPI())/(size[1]/(vobDrawList.len())));
		scrollObjectList(pt);		
	}
	
	function showGUiObjectList(val){
		listObjectVisible = val
		
		for(local i = 0; i < listObject.len(); i++){
			if("type" in listObject[i]){
				listObject[i].toggle(val);
			}else{
				listObject[i].visible = val;
			}		
		}	
		if(val == false){
			foreach(id, data in vobDrawList)
				data.text.visible = false;	
		}else{
			showObjectList();
		}
	}
	
	function showNearbyObjectList(val){
		nearbyObjectVisible = val
		
		for(local i = 0; i < nearbyObject.len(); i++){
			if("type" in nearbyObject[i]){
				nearbyObject[i].toggle(val);
			}else{
				nearbyObject[i].visible = val;
			}		
		}
	}
	
	function start(val){
		isPressedStripe = false;
		selectedId = -1;
		isOpen = val;
		disableAllControls(!val);
		setCursorVisible(val);
		//Camera.movementEnabled = !val;
		setFreeze(val);
		
		hud.toggle(!val);
		Chat.toggle(!val)
		
		helpText.visible = val;
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(val);
			}else{
				main[i].visible = val;
			}
		}

	
		for(local i = 0; i < listObject.len(); i++){
			if(listObjectVisible){
				if("type" in listObject[i]){
					listObject[i].toggle(val);
				}else{
					listObject[i].visible = val;
				}
			}else{
				if("type" in listObject[i]){
					listObject[i].toggle(false);
				}else{
					listObject[i].visible = false;
				}			
			}
		}		
		
		for(local i = 0; i < nearbyObject.len(); i++){
			if(nearbyObjectVisible){
				if("type" in nearbyObject[i]){
					nearbyObject[i].toggle(val);
				}else{
					nearbyObject[i].visible = val;
				}
			}else{
				if("type" in nearbyObject[i]){
					nearbyObject[i].toggle(false);
				}else{
					nearbyObject[i].visible = false;
				}
			
			}
		}		
		
		if(val){
			if(vobDrawList.len() == 0)
				fillObjectList();
		
			setCursorPosition(8192/2, 8192/2);	
			guiValidate.setOpen("WORLDBUILDER")
			preview.addToWorld();		
			updateVob();
			local pos = getPlayerPosition(heroId);
			preview.setPosition(pos.x,pos.y,pos.z);
			showObjectList();
			setCameraMode(camMode);
			
			local rpos = listObject[2].getSliderPosition();
			listObject[2].setSliderPosition(rpos[0],4 * PPI());
			begin = 0;
			
			
		}else{
			foreach(id, data in vobDrawList)
				data.text.visible = false;
		
			guiValidate.setOpen(null)
			preview.removeFromWorld();
				if(isFreeCamEnabled())
					enableFreeCam(false);
			Camera.setTargetPlayer(heroId);
			//speed = 50;
		}
		showHelp(false);
	}
	
	function addVob(){
		local pos = worldBuilder.preview.getPosition()
		local rotation = worldBuilder.preview.getRotation()
		local packet = Packet(PacketId.WORLDBUILDER_ADDVOB);
		packet.writeFloat(pos.x)
		packet.writeFloat(pos.y)
		packet.writeFloat(pos.z)	
		packet.writeFloat(rotation.x)
		packet.writeFloat(rotation.y)
		packet.writeFloat(rotation.z)
		packet.writeBool(worldBuilder.preview.cdStatic);
		packet.writeBool(worldBuilder.preview.cdDynamic);
		//packet.writeBool(worldBuilder.activeFloor);
		packet.writeString(vobList[worldBuilder.scrollList][0]);
		packet.writeUInt8(vobList[worldBuilder.scrollList][1]);
		packet.send(RELIABLE);	
	}
	
	function removeLastVob(){
		local packet = Packet(PacketId.WORLDBUILDER_REMOVELASTVOB);
		packet.send(RELIABLE);
	}
	
	function positionVob(course){
		local position = worldBuilder.preview.getPosition();
		local rotation = worldBuilder.preview.getRotation();
		switch(course) {
		   case COURSE.UP:
			   worldBuilder.preview.setPosition(position.x, position.y + worldBuilder.speed, position.z);
		   break;
		 
		   case COURSE.DOWN:
			   worldBuilder.preview.setPosition(position.x, position.y - worldBuilder.speed, position.z);
		   break;
		 
		   case COURSE.LEFT:
			   worldBuilder.preview.setPosition(position.x + (sin(((rotation.y - 90) - floor(rotation.y / 360) * 360) * 3.14 / 180.0) * worldBuilder.speed), position.y, position.z + (cos(((rotation.y - 90) - floor(rotation.y / 360) * 360) * 3.14 / 180.0) * worldBuilder.speed));
		   break;
		 
		   case COURSE.RIGHT:
			   worldBuilder.preview.setPosition(position.x + (sin(((rotation.y + 90) - floor(rotation.y / 360) * 360) * 3.14 / 180.0) * worldBuilder.speed), position.y, position.z + (cos(((rotation.y + 90) - floor(rotation.y / 360) * 360) * 3.14 / 180.0) * worldBuilder.speed));
		   break;
		 
		   case COURSE.FRONT:
			   worldBuilder.preview.setPosition(position.x + (sin(rotation.y * 3.14 / 180.0) * worldBuilder.speed), position.y, position.z + (cos(rotation.y * 3.14 / 180.0) * worldBuilder.speed));  
		   break;
		 
		   case COURSE.BACK:
			   worldBuilder.preview.setPosition(position.x - (sin(rotation.y * 3.14 / 180.0) * worldBuilder.speed), position.y, position.z - (cos(rotation.y * 3.14 / 180.0) * worldBuilder.speed));      
		   break;
		}

		if(worldBuilder.activeFloor)
			worldBuilder.preview.floor();
	}
	
	function rotationVob(course = null){
		local rotation = worldBuilder.preview.getRotation();
		switch(course) {
		   case COURSE.UP:
			   worldBuilder.preview.setRotation(rotation.x + ceil(worldBuilder.speed / 10), rotation.y, rotation.z);
		   break;
		 
		   case COURSE.DOWN:
			   worldBuilder.preview.setRotation(rotation.x - ceil(worldBuilder.speed / 10), rotation.y, rotation.z);
		   break;
					 
		   case COURSE.RIGHT:
			   worldBuilder.preview.setRotation(rotation.x, rotation.y + ceil(worldBuilder.speed / 10), rotation.z);
		   break;
		 
		   case COURSE.LEFT:
			   worldBuilder.preview.setRotation(rotation.x, rotation.y - ceil(worldBuilder.speed / 10), rotation.z);
		   break;
		 
		   case COURSE.FRONT:
			   worldBuilder.preview.setRotation(rotation.x, rotation.y, rotation.z + ceil(worldBuilder.speed / 10));
		   break;
		 
		   case COURSE.BACK:
			   worldBuilder.preview.setRotation(rotation.x, rotation.y, rotation.z - ceil(worldBuilder.speed / 10));    
		   break;
		 
		   default:
			   worldBuilder.preview.setRotation(0, 0, 0);      
		}				
	}
	
	function setSpeed(value){
		if((worldBuilder.speed + value) > 0)
		   worldBuilder.speed += value;
		   
		worldBuilder.main[15].text = ""+worldBuilder.speed;
	}
	
	function scrollVob(value){
		if(vobList.len() > (worldBuilder.scrollList + value) && 0 <= (worldBuilder.scrollList + value))
		   worldBuilder.scrollList += value;
		else
		   if((worldBuilder.scrollList + value) >= vobList.len())
			   worldBuilder.scrollList = 0; else worldBuilder.scrollList = vobList.len() - 1;
			   
		worldBuilder.updateVob();
	}
	
	function updateVob(){
		if(worldBuilder.scrollList in vobList){
			worldBuilder.preview.visual = vobList[worldBuilder.scrollList][0];
			worldBuilder.rotationVob(); 
			
			worldBuilder.main[5].text = vobList[worldBuilder.scrollList][0];
		}
	}
	
	function isClick(text, x, y){
		local pos = text.getPosition();
		if(x > pos.x && x < pos.x + text.width && y > pos.y && y < pos.y + text.height){
			return true;
		}
			return false;
	}	
	
	function cdVob(value){
		switch(value){
			case 1:
			
				local dyn = !worldBuilder.preview.cdStatic;
				local test = (dyn == true) ? "TAK" : "NIE";
				worldBuilder.main[7].text = test
				worldBuilder.preview.cdStatic = dyn;
				
			break;
			case 2:
			
				local dyn = !worldBuilder.preview.cdDynamic;
				local test = (dyn == true) ? "TAK" : "NIE";
				worldBuilder.main[9].text = test
				worldBuilder.preview.cdDynamic = dyn;
			
			break;
			case 3:
				local dyn = !worldBuilder.activeFloor;
				local test = (dyn == true) ? "TAK" : "NIE";
				worldBuilder.main[11].text = test
				worldBuilder.activeFloor = dyn
			break;			
		}
	}
	
	function setCameraMode(mode = null){
		if(mode == null)
			mode = (worldBuilder.camMode == 1) ? 2 : 1;
		
		worldBuilder.camMode = mode;

		switch(mode){
			case 1: //Behind vob
				enableFreeCam(false);
				Camera.setTargetVob(worldBuilder.preview)
			break;
			case 2: //freecam
				
				if(!(isFreeCamEnabled()))
					enableFreeCam(true)
			break;
		}
	}
	
	function onMouseWheel(value){
		if(worldBuilder != null){
			if(worldBuilder.isOpen){
				if(value == 1)
					value = 0.5;
					
				if(value == -1)
					value = -0.5;
					
				local txtBGpos = worldBuilder.listObject[0].getPosition();
				local txtBGsize = worldBuilder.listObject[0].getSize();
				local cursor = getCursorPosition();
				if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
				
					local rpos = worldBuilder.listObject[2].getSliderPosition();
					local size = worldBuilder.listObject[2].getSize();
					local pos = worldBuilder.listObject[2].getPosition();
					local posY = rpos[1] -= (value * PPI());
					if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
						worldBuilder.listObject[2].setSliderPosition(rpos[0],posY);
						worldBuilder.updateBegin();
					}
				}
			}		
		}
	}	
	
	function onMouseDown(mouseBtn){
		if(worldBuilder != null){
			if(worldBuilder.isOpen){
				local cursor = getCursorPosition();
				if(worldBuilder.listObject[3].isClick(cursor.x,cursor.y)){ //Up
					worldBuilder.onMouseWheel(0.5)
				}
				if(worldBuilder.listObject[4].isClick(cursor.x,cursor.y)){ // Down
					worldBuilder.onMouseWheel(-0.5)
				}
				
				foreach(id, data in vobDrawList){
					if(worldBuilder.isClick(data.text, cursor.x, cursor.y)){
						worldBuilder.scrollList = id;
						worldBuilder.updateVob();
					}
				}
			}
		}
	}	
	
	function onRender(){
		if(worldBuilder != null){
			if(worldBuilder.isOpen){
				local cursor = getCursorPosition();
				foreach(id, data in vobDrawList){
					if(worldBuilder.isClick(data.text, cursor.x, cursor.y)){
						if(worldBuilder.selectedId != id){
							if(worldBuilder.selectedId != -1)
								vobDrawList[worldBuilder.selectedId].text.color.set(255,255,255);
							vobDrawList[id].text.color.set(235, 166, 38);
							worldBuilder.selectedId = id;
						}
					}else{
						if(worldBuilder.selectedId != -1 && worldBuilder.selectedId == id){
							vobDrawList[worldBuilder.selectedId].text.color.set(255, 255, 255);
							worldBuilder.selectedId = -1;
						}
					}
				}
				
					if(worldBuilder.listObject[3].isClick(cursor.x,cursor.y)){
						if(worldBuilder.listObject[3].getTexture() != "MINI_ARROW_TOP2.TGA"){
							worldBuilder.listObject[3].setTexture("MINI_ARROW_TOP2.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						worldBuilder.listObject[3].setTexture("MINI_ARROW_TOP2_T.TGA");
					}
					if(worldBuilder.listObject[4].isClick(cursor.x,cursor.y)){
						if(worldBuilder.listObject[4].getTexture() != "MINI_ARROW_BOT2.TGA"){
							worldBuilder.listObject[4].setTexture("MINI_ARROW_BOT2.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						worldBuilder.listObject[4].setTexture("MINI_ARROW_BOT2_T.TGA");
					}				
				
					if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
						local size = worldBuilder.listObject[2].getSize();
						local pos = worldBuilder.listObject[2].getPosition();
						if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 1.25*PPI()){
							worldBuilder.isPressedStripe = true;
							local rpos = worldBuilder.listObject[2].getSliderPosition();
							worldBuilder.listObject[2].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
						}
						if(worldBuilder.isPressedStripe != false){
							if (cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 1.25*PPI()){
								if(vobDrawList.len() != 0){
									local rpos = worldBuilder.listObject[2].getSliderPosition();
									worldBuilder.listObject[2].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
									worldBuilder.updateBegin();
								}
							}
						}
					}
									
			
				if(getTickCount() >= worldBuilder.tick){
					local pos = worldBuilder.preview.getPosition();
					local rot = worldBuilder.preview.getRotation();
					
					worldBuilder.main[1].text = "X = "+pos.x+", Y = "+pos.y+", Z = "+pos.z;
					worldBuilder.main[3].text = "X = "+rot.x+", Y = "+rot.y+", Z = "+rot.z;
					
					worldBuilder.tick = getTickCount() + 500;
				}
				if(getTickCount() >= worldBuilder.moveTick){
					if(!(isFreeCamEnabled())){
						if(isKeyPressed(KEY_W))
							worldBuilder.positionVob(COURSE.FRONT);
							
						if(isKeyPressed(KEY_S))
							worldBuilder.positionVob(COURSE.BACK);
							
						if(isKeyPressed(KEY_K))
							worldBuilder.positionVob(COURSE.UP);
							
						if(isKeyPressed(KEY_M))
							worldBuilder.positionVob(COURSE.DOWN);
							
						if(isKeyPressed(KEY_A))
							worldBuilder.positionVob(COURSE.LEFT);
							
						if(isKeyPressed(KEY_D))
							worldBuilder.positionVob(COURSE.RIGHT);
							
						if(isKeyPressed(KEY_Q))
							worldBuilder.positionVob(COURSE.LEFT);
							
						if(isKeyPressed(KEY_E))
							worldBuilder.positionVob(COURSE.RIGHT);	
							
						if(isKeyPressed(KEY_NUMPAD8)) 
							worldBuilder.rotationVob(COURSE.UP);	

						if(isKeyPressed(KEY_NUMPAD2))
							worldBuilder.rotationVob(COURSE.DOWN);	

						if(isKeyPressed(KEY_NUMPAD4))
							worldBuilder.rotationVob(COURSE.FRONT);	

						if(isKeyPressed(KEY_NUMPAD6))
							worldBuilder.rotationVob(COURSE.BACK);	
					}
					worldBuilder.moveTick = getTickCount() + 100;
				}
			}
		}
	}	

	function onKeyDown(key){
		if(worldBuilder != null){
			if(Player.LogedIn){
				if(worldBuilder.isOpen){
					if(!(isFreeCamEnabled())){
						switch(key){
							case KEY_ESCAPE:
								worldBuilder.start(false);
							break;
							case KEY_RETURN: 
								worldBuilder.addVob(); 
							break;                
							case KEY_DELETE: 
								worldBuilder.removeLastVob(); 
							break;                      
							case KEY_HOME: 
								worldBuilder.rotationVob(); 
							break;              
							case KEY_UP: 
								worldBuilder.setSpeed(1); 
							break;                  
							case KEY_DOWN: 
								worldBuilder.setSpeed(-1); 
							break;      
							case KEY_RIGHT: 
								worldBuilder.scrollVob(1); 
							break;
							case KEY_LEFT:
								worldBuilder.scrollVob(-1); 
							break;	
							case KEY_1:
								worldBuilder.cdVob(1);
							break;								
							case KEY_2:
								worldBuilder.cdVob(2);
							break;								
							case KEY_3:
								worldBuilder.cdVob(3);
							break;	
							case KEY_4:
								worldBuilder.showGUiObjectList((worldBuilder.listObjectVisible) ? false : true)
							break;
							case KEY_5:
								worldBuilder.showNearbyObjectList((worldBuilder.nearbyObjectVisible) ? false : true)
							break;
							case KEY_P:
								worldBuilder.showHelp((worldBuilder.isOpenHelp) ? false : true);
							break;
						}
					}
					if(key == KEY_LSHIFT){
						worldBuilder.setCameraMode();				
					}
				}
			}
		}
	}
	
	function onPacket(packet){
		local packetId = packet.readId();
		switch(packetId){
			case PacketId.WORLDBUILDER_RUN:
				if(!(worldBuilder.isOpen))
					worldBuilder.start(true);
			break;	
		}
	}
}

worldBuilder <- WorldBuilder();
addEventHandler("onPacket", worldBuilder.onPacket.bindenv(WorldBuilder));
addEventHandler("onKeyDown", worldBuilder.onKeyDown.bindenv(WorldBuilder));
addEventHandler("onRender", worldBuilder.onRender.bindenv(WorldBuilder));
addEventHandler("onMouseDown", worldBuilder.onMouseDown.bindenv(WorldBuilder));
addEventHandler("onMouseWheel", worldBuilder.onMouseWheel.bindenv(WorldBuilder));