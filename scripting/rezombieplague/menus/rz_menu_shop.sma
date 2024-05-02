#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>
#include <rezp_util>

const ITEMS_MAX_PAGE_ITEMS = 7;

enum _:SelectWeaponsData
{
	SelectWeapon_Reference[RZ_MAX_REFERENCE_LENGTH],
	SelectWeapon_Name[RZ_MAX_LANGKEY_LENGTH],
	bool:SelectWeapon_IsCustom,
	SelectWeapon_CustomId,
};

new const GAME_MENU_ID[] = "Show_ShopMenu";
new g_iMenu_Game;
new g_iMenuPage[MAX_PLAYERS + 1];
new Array:g_aMenuItems[MAX_PLAYERS + 1];
new Array:g_aListWeapon;

enum _:ShopCvars
{
	PRICE_VSK,
	PRICE_AWP,
	PRICE_AK,
	PRICE_M4A4,
	PRICE_ARMOR,
	PRICE_CROW,
	PRICE_AKBP,
	PRICE_FROST,
	PRICE_FIRE
}; new g_pShopCvar[ShopCvars];

public plugin_init() {
	for (new i = 1; i <= MaxClients; i++)
		g_aMenuItems[i] = ArrayCreate(1, 0);
	g_aListWeapon = ArrayCreate(32, 0);
	register_plugin("[ReZP] Shop", REZP_VERSION_STR, "NightMira");
	
	new const cmds[][] = { "shop", "say /shop" };

	for (new i = 0; i < sizeof(cmds); i++)
		register_clcmd(cmds[i], "@Command_GameMenu");

	g_iMenu_Game = register_menuid(GAME_MENU_ID);
	register_menucmd(g_iMenu_Game, 1023, "@HandleMenu_Shop");
	Cvars();
}

Cvars() {
	g_pShopCvar[PRICE_VSK] = register_cvar("rezp_shop_price_vsk", "20");
	@SetCostItem(g_pShopCvar[PRICE_VSK], "weapon_customvsk94");
	g_pShopCvar[PRICE_AWP] = register_cvar("rezp_shop_price_awp", "30");
	@SetCostItem(g_pShopCvar[PRICE_AWP], "weapon_customawp");
	g_pShopCvar[PRICE_AK] = register_cvar("rezp_shop_price_ak", "30");
	@SetCostItem(g_pShopCvar[PRICE_AK], "weapon_customak");
	g_pShopCvar[PRICE_M4A4] = register_cvar("rezp_shop_price_m4a4", "30");
	@SetCostItem(g_pShopCvar[PRICE_M4A4], "weapon_customm4a4");
	g_pShopCvar[PRICE_ARMOR] = register_cvar("rezp_shop_price_armor", "30");
	@SetCostItem(g_pShopCvar[PRICE_ARMOR], "human_armor");
	g_pShopCvar[PRICE_CROW] = register_cvar("rezp_shop_price_crow", "30");
	@SetCostItem(g_pShopCvar[PRICE_CROW], "weapon_customcrow");
	g_pShopCvar[PRICE_AKBP] = register_cvar("rezp_shop_price_akbp", "30");
	@SetCostItem(g_pShopCvar[PRICE_AKBP], "weapon_customak47bp");
	g_pShopCvar[PRICE_FROST] = register_cvar("rezp_shop_price_froze", "2");
	@SetCostItem(g_pShopCvar[PRICE_FROST], "human_frostgrenade");
	g_pShopCvar[PRICE_FIRE] = register_cvar("rezp_shop_price_fire", "2");
	@SetCostItem(g_pShopCvar[PRICE_FIRE], "human_firegrenade");
	//g_pShopCvar[PRICE_AKBP] = register_cvar("rezp_shop_price_antidote", "100");
	//@SetCostItem(g_pShopCvar[PRICE_AKBP], "human_frostgrenade");
	//g_pShopCvar[PRICE_AKBP] = register_cvar("rezp_shop_price_he", "100");
	//@SetCostItem(g_pShopCvar[PRICE_AKBP], "human_frostgrenade");
}

@SetCostItem(pCvar, sHandleWeapon[]) {
	new item = rz_items_find(sHandleWeapon);
	new iCost = get_pcvar_num(pCvar);
	rz_item_set(item, RZ_ITEM_COST, iCost);
	ArrayPushString(g_aListWeapon, sHandleWeapon);
}

@Command_GameMenu(iPlayer) {
	if(
		(get_member(iPlayer, m_iTeam) == TEAM_CT || 
		get_member(iPlayer, m_iTeam) == TEAM_TERRORIST) 
		&& is_user_alive(iPlayer)
	) {
		Show_ShopMenu(iPlayer, g_iMenuPage[iPlayer] = 0);
	}
	return PLUGIN_HANDLED;
}

Show_ShopMenu(iPlayer, iPos) {
	if(iPos < 0) return PLUGIN_HANDLED;
	
	ArrayClear(g_aMenuItems[iPlayer]);
	//if(get_member(iPlayer, m_iTeam) == TEAM_CT) {

	new itemStart = rz_items_start();
	new itemSize = rz_items_size();
	new sHandle[32];

	for (new i = itemStart; i < itemStart + itemSize; i++)
	{
		rz_item_get(i, RZ_ITEM_HANDLE, sHandle, 32);
		if (ArrayFindString(g_aListWeapon, sHandle) == -1)
			continue;

		ArrayPushCell(g_aMenuItems[iPlayer], i);
	}

	new itemNum = ArraySize(g_aMenuItems[iPlayer]);
	new bool:singlePage = bool:(itemNum < 9);
	new itemPerPage = singlePage ? 8 : ITEMS_MAX_PAGE_ITEMS;
	new i = min(iPos * itemPerPage, itemNum);
	new start = i - (i % itemPerPage);
	new end = min(start + itemPerPage, itemNum);

	g_iMenuPage[iPlayer] = start / itemPerPage;

	new account = get_member(iPlayer, m_iAccount);
	new bool:ammoPacksEnabled = bool:rz_main_get(RZ_MAIN_AMMOPACKS_ENABLED);
	new keys;
	new len;
	new index;
	new item;
	new text[MAX_MENU_LENGTH];
	new name[RZ_MAX_LANGKEY_LENGTH];
	new cost;

	SetGlobalTransTarget(iPlayer);

	if (singlePage)
		add_formatex("\y%s^n^n", get_member(iPlayer, m_iTeam) == TEAM_CT ? "Магазин Снаряжения" : "Магазин за Зомби");
	else
		add_formatex("\y%s \r%d/%d^n^n", get_member(iPlayer, m_iTeam) == TEAM_CT ? "Магазин Снаряжения" : "Магазин за Зомби", g_iMenuPage[iPlayer] + 1, ((itemNum - 1) / itemPerPage) + 1);

	if (!itemNum)
	{
		add_formatex("\r%d. \d%l^n", ++item, "RZ_EMPTY");
	}
	else
	{
		for (i = start; i < end; i++)
		{
			index = ArrayGetCell(g_aMenuItems[iPlayer], i);

			rz_item_get(index, RZ_ITEM_NAME, name, charsmax(name));
			cost = rz_item_get(index, RZ_ITEM_COST);

			if (account >= cost && rz_items_player_get_status(iPlayer, index) == RZ_CONTINUE)
			{
				add_formatex("\r%d. \w%l \y%l^n", item + 1, name, ammoPacksEnabled ? "RZ_FMT_AMMOPACKS" : "RZ_FMT_DOLLARS", cost);
				keys |= (1<<item);
			}
			else
			{
				add_formatex("\r%d. \d%l \y%l^n", item + 1, name, ammoPacksEnabled ? "RZ_FMT_AMMOPACKS" : "RZ_FMT_DOLLARS", cost);
			}

			item++;
		}
	}

	if (!singlePage)
	{
		for (i = item; i < ITEMS_MAX_PAGE_ITEMS; i++)
			add_formatex("^n");

		if (end < itemNum)
		{
			add_formatex("^n\r8. \w%l", "RZ_NEXT");
			keys |= MENU_KEY_8;
		}
		else if (g_iMenuPage[iPlayer])
			add_formatex("^n\d8. %l", "RZ_NEXT");
	}

	add_formatex("^n\r9. \w%l", "RZ_BACK");
	keys |= MENU_KEY_9;

	add_formatex("^n\r0. \w%l", "RZ_CLOSE");
	keys |= MENU_KEY_0;

	return show_menu(iPlayer, keys, text, -1, GAME_MENU_ID);
}

		/*switch(iPos) {
			case 0: {
				new index = ArrayGetCell(g_aMenuItems[iPlayer], 0);

				rz_item_get(index, RZ_ITEM_NAME, name, charsmax(name));
				new cost = rz_item_get(index, RZ_ITEM_COST);

				if (rz_items_player_get_status(iPlayer, index) == RZ_CONTINUE)
				{
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r%d. \w%l \y%l^n", 0 + 1, name, ammoPacksEnabled ? "RZ_FMT_AMMOPACKS" : "RZ_FMT_DOLLARS", cost);
					iKeys |= (1<<0);
				}
				if(iPack >= get_pcvar_num(g_pShopCvar[PRICE_VSK])) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. \wVSK-94 [20]^n");
					iKeys |= (1<<0);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. VSK-94 [30]^n");

				if(iPack >= 15) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. \wAWP [15]^n");
					iKeys |= (1<<1);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. AWP [15]^n");
				
				if(iPack >= 15) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. \wAK-47 [15]^n");
					iKeys |= (1<<2);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. AK-47 [15]^n");
				
				if(iPack >= 15) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. \wM4A4 [15]^n");
					iKeys |= (1<<3);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. M4A4 [15]^n");
				
				if(iPack >= 20) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r5. \wБроня [20]^n");
					iKeys |= (1<<4);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r5. Броня [20]^n");

				if(iPack >= 20) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r6. \wCROW-11 [20]^n");
					iKeys |= (1<<5);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r6. CROW-11 [20]^n");
				
				if(iPack >= 25) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r7. \wAK-47 Black Paladin [25]^n");
					iKeys |= (1<<6);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r7. AK-47 Black Paladin [25]^n");

				iKeys |= (1<<7);
				iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y8. \wНазад");
				iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y9. \wВперёд");
				formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y0. \wВыход");
			}

			case 1: {
				if(iPack >= 2) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. \wГраната Заморозка [2]^n");
					iKeys |= (1<<0);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. Граната Заморозка [2]^n");

				if(iPack >= 2) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. \wГраната Огненная [2]^n");
					iKeys |= (1<<1);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. Граната Огненная [2]^n");

				if(iPack >= 100) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. \wГраната Анти-дот [100]^n");
					iKeys |= (1<<2);
				}
				else formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. Граната Анти-дот [100]^n");

				if(iPack >= 100) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. \wГраната Разрывная [100]^n");
					iKeys |= (1<<3);
				}
				else formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. Граната Разрывная [100]^n");

				iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y9. \wНазад");
				formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y0. \wВыход");
			}
	else if(get_member(iPlayer, m_iTeam) == TEAM_TERRORIST) {
		if(iPack >= 50) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. \wГраната вирус [50]^n");
			iKeys |= (1<<0);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. Граната вирус [50]^n");

		if(iPack >= 30) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. \wАнти дот [30]^n");
			iKeys |= (1<<1);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. Анти дот [30]^n");
		
		if(iPack >= 10) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. \wБешенство [10]^n");
			iKeys |= (1<<2);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. Бешенство [10]^n");
		
		if(iPack >= 1) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. \wГраната [1]^n");
			iKeys |= (1<<3);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. Граната [1]^n");
		
		iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y9. \wНазад");
		formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y0. \wВыход");
	}

	show_menu(iPlayer, keys, text, -1, GAME_MENU_ID);
}*/

public @HandleMenu_Shop(iPlayer, key) {
	if (key == 9)
		return PLUGIN_HANDLED;

	if (rz_game_is_warmup())
		return PLUGIN_HANDLED;

	if (get_member_game(m_bRoundTerminating))
		return PLUGIN_HANDLED;

	if (ArraySize(g_aMenuItems[iPlayer]) > 7)
	{
		switch (key)
		{
			case 7:
			{
				Show_ShopMenu(iPlayer, ++g_iMenuPage[iPlayer]);
				return PLUGIN_HANDLED;
			}
			case 8:
			{
				Show_ShopMenu(iPlayer, --g_iMenuPage[iPlayer]);
				return PLUGIN_HANDLED;
			}
		}
	}

	new item = ArrayGetCell(g_aMenuItems[iPlayer], g_iMenuPage[iPlayer] * ITEMS_MAX_PAGE_ITEMS + key);

	if (rz_items_player_get_status(iPlayer, item) > RZ_CONTINUE)
	{
		return PLUGIN_HANDLED;
	}

	new cost = rz_item_get(item, RZ_ITEM_COST);
	new name[RZ_MAX_LANGKEY_LENGTH];
	
	rz_item_get(item, RZ_ITEM_NAME, name, charsmax(name));

	if (get_member(iPlayer, m_iAccount) < cost)
	{
		rz_print_chat(iPlayer, print_team_default, "%L", LANG_PLAYER, "RZ_ITEMS_INSUFFICIENT_FUNDS",
			LANG_PLAYER, name,
			LANG_PLAYER, rz_main_get(RZ_MAIN_AMMOPACKS_ENABLED) ? "RZ_FMT_AMMOPACKS" : "RZ_FMT_DOLLARS", cost);
		return PLUGIN_HANDLED;
	}

	rg_add_account(iPlayer, -cost);

	rz_items_player_give(iPlayer, item);
	rz_print_chat(0, iPlayer, "%l", "RZ_ITEMS_PLAYER_BOUGHT", iPlayer, name);
	
	return PLUGIN_HANDLED;
}#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>
#include <rezp_util>

enum _:SelectWeaponsData
{
	SelectWeapon_Reference[RZ_MAX_REFERENCE_LENGTH],
	SelectWeapon_Name[RZ_MAX_LANGKEY_LENGTH],
	bool:SelectWeapon_IsCustom,
	SelectWeapon_CustomId,
};

new const GAME_MENU_ID[] = "Show_ShopMenu";
new g_iMenu_Game;

enum _:ShopCvars
{
	PRICE_VSK,
	PRICE_AWP,
	PRICE_AK,
	PRICE_M4A4,
	PRICE_ARMOR,
	PRICE_CROW,
	PRICE_AKBP
}; new g_pShopCvar[ShopCvars];

new g_iMenuPosition[33];

public plugin_init() {
	register_plugin("[ReZP] Shop", REZP_VERSION_STR, "NightMira");
	
	new const cmds[][] = { "shop", "say /shop" };

	for (new i = 0; i < sizeof(cmds); i++)
		register_clcmd(cmds[i], "@Command_GameMenu");

	g_iMenu_Game = register_menuid(GAME_MENU_ID);
	register_menucmd(g_iMenu_Game, 1023, "@HandleMenu_Shop");
	Cvars();
}

Cvars() {
	g_pShopCvar[PRICE_VSK] = register_cvar("rezp_shop_price_vsk", "20");
	g_pShopCvar[PRICE_AWP] = register_cvar("rezp_shop_price_awp", "30");
	g_pShopCvar[PRICE_AK] = register_cvar("rezp_shop_price_ak", "30");
	g_pShopCvar[PRICE_M4A4] = register_cvar("rezp_shop_price_m4a4", "30");
	g_pShopCvar[PRICE_ARMOR] = register_cvar("rezp_shop_price_armor", "30");
	g_pShopCvar[PRICE_CROW] = register_cvar("rezp_shop_price_crow", "30");
	g_pShopCvar[PRICE_AKBP] = register_cvar("rezp_shop_price_akbp", "30");
}

@Command_GameMenu(iPlayer) {
	if(
		(get_member(iPlayer, m_iTeam) == TEAM_CT || 
		get_member(iPlayer, m_iTeam) == TEAM_TERRORIST) 
		&& is_user_alive(iPlayer)
	) {
		Show_ShopMenu(iPlayer, g_iMenuPosition[iPlayer] = 0);
	}
	return PLUGIN_HANDLED;
}

Show_ShopMenu(iPlayer, iPos) {
	if(iPos < 0) return PLUGIN_HANDLED;

	new szMenu[512], iKeys = (1<<8|1<<9),
	iPack = get_member(iPlayer, m_iAccount),
	iLen = formatex(szMenu, charsmax(szMenu), "\y%s^n^n", get_member(iPlayer, m_iTeam) == TEAM_CT ? "Магазин Снаряжения" : "Магазин за Зомби");

	if(get_member(iPlayer, m_iTeam) == TEAM_CT) {
		switch(iPos) {
			case 0: {
				if(iPack >= get_pcvar_num(g_pShopCvar[PRICE_VSK])) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. \wVSK-94 [%i]^n", get_pcvar_num(g_pShopCvar[PRICE_VSK]));
					iKeys |= (1<<0);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. VSK-94 [30]^n");

				if(iPack >= 15) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. \wAWP [15]^n");
					iKeys |= (1<<1);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. AWP [15]^n");
				
				if(iPack >= 15) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. \wAK-47 [15]^n");
					iKeys |= (1<<2);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. AK-47 [15]^n");
				
				if(iPack >= 15) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. \wM4A4 [15]^n");
					iKeys |= (1<<3);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. M4A4 [15]^n");
				
				if(iPack >= 20) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r5. \wБроня [20]^n");
					iKeys |= (1<<4);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r5. Броня [20]^n");

				if(iPack >= 20) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r6. \wCROW-11 [20]^n");
					iKeys |= (1<<5);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r6. CROW-11 [20]^n");
				
				if(iPack >= 25) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r7. \wAK-47 Black Paladin [25]^n");
					iKeys |= (1<<6);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r7. AK-47 Black Paladin [25]^n");

				iKeys |= (1<<7);
				iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y8. \wНазад");
				iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y9. \wВперёд");
				formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y0. \wВыход");
			}

			case 1: {
				if(iPack >= 2) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. \wГраната Заморозка [2]^n");
					iKeys |= (1<<0);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. Граната Заморозка [2]^n");

				if(iPack >= 2) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. \wГраната Огненная [2]^n");
					iKeys |= (1<<1);
				}
				else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. Граната Огненная [2]^n");

				if(iPack >= 100) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. \wГраната Анти-дот [100]^n");
					iKeys |= (1<<2);
				}
				else formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. Граната Анти-дот [100]^n");

				if(iPack >= 100) {
					iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. \wГраната Разрывная [100]^n");
					iKeys |= (1<<3);
				}
				else formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. Граната Разрывная [100]^n");

				iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y9. \wНазад");
				formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y0. \wВыход");
			}
		}
	}
	else if(get_member(iPlayer, m_iTeam) == TEAM_TERRORIST) {
		if(iPack >= 50) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. \wГраната вирус [50]^n");
			iKeys |= (1<<0);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r1. Граната вирус [50]^n");

		if(iPack >= 30) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. \wАнти дот [30]^n");
			iKeys |= (1<<1);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r2. Анти дот [30]^n");
		
		if(iPack >= 10) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. \wБешенство [10]^n");
			iKeys |= (1<<2);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r3. Бешенство [10]^n");
		
		if(iPack >= 1) {
			iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. \wГраната [1]^n");
			iKeys |= (1<<3);
		}
		else iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "\r4. Граната [1]^n");
		
		iLen += formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y9. \wНазад");
		formatex(szMenu[iLen], charsmax(szMenu) - iLen, "^n\y0. \wВыход");
	}

	return show_menu(iPlayer, iKeys, szMenu, -1, "Show_ShopMenu");
}

public @HandleMenu_Shop(iPlayer, iKey) {
	new iPack = get_member(iPlayer, m_iAccount), item;

	if(get_member(iPlayer, m_iTeam) == TEAM_CT) {
		switch(g_iMenuPosition[iPlayer]) {
			case 0: {
				switch(iKey) {
					case 0: {
						GiveWeapon(iPlayer, "weapon_vsk");
					}
					case 1: {
						GiveWeapon(iPlayer, "weapon_shop_awp");
					}
					case 2: {
						GiveWeapon(iPlayer, "weapon_shop_ak47");
					}
					case 3: {
						GiveWeapon(iPlayer, "weapon_m4a4");
					}
					case 4: {
						client_cmd(iPlayer, "armor");
					}
					case 5: {
						GiveWeapon(iPlayer, "weapon_crow11");
					}
					case 6: {
						GiveWeapon(iPlayer, "weapon_ak47bp");
					}
					case 7: {
						client_cmd(iPlayer, "gamemenu");
					}
					case 8: { 
						Show_ShopMenu(iPlayer, ++g_iMenuPosition[iPlayer]);
					}
					case 9: {
						return PLUGIN_HANDLED;
					}
				}
			}
			case 1: {
				switch(iKey) {
					case 0: {
						client_cmd(iPlayer, "frost");
					}
					case 1: {
						GiveWeapon(iPlayer, "grenade_fire");
					}
					case 2: {
						client_cmd(iPlayer, "antigrenade");
					}
					case 3: {
						client_cmd(iPlayer, "heextra");
					}
					case 8: {
						return Show_ShopMenu(iPlayer, g_iMenuPosition[iPlayer] = 0);
					}
					case 9: return PLUGIN_HANDLED;
				}
			}
		}
	}
	else {
		switch(iKey) {
			case 0: {
				client_cmd(iPlayer, "virus");
			}
			case 1: {
				client_cmd(iPlayer, "anti");
			}
			case 2: {
				client_cmd(iPlayer, "rabies");
			}
			case 3: {
				client_cmd(iPlayer, "jump");
			}
			case 8: {
				client_cmd(iPlayer, "gamemenu");
			}
			case 9: {
				return PLUGIN_HANDLED;
			}
		}
	}
	return Show_ShopMenu(iPlayer, g_iMenuPosition[iPlayer]);
}

GiveWeapon(iPlayer, handle[]) {
	new WeaponIdType:weaponId = any:rz_weapons_default_find(handle);
	new bool:found;
	new data[SelectWeaponsData];
	new item;

	if (weaponId)
	{
		copy(data[SelectWeapon_Reference], charsmax(data[SelectWeapon_Reference]), handle);
		rz_weapon_default_get(weaponId, RZ_DEFAULT_WEAPON_NAME, data[SelectWeapon_Name], charsmax(data[SelectWeapon_Name]));

		found = true;
	}

	if (!found)
	{
		new weapon;

		weapon = rz_weapons_find(handle);
		if (weapon)
		{
			rz_weapon_get(weapon, RZ_WEAPON_REFERENCE, data[SelectWeapon_Reference], charsmax(data[SelectWeapon_Reference]));
			rz_weapon_get(weapon, RZ_WEAPON_NAME, data[SelectWeapon_Name], charsmax(data[SelectWeapon_Name]));
			
			found = true;
		}

		data[SelectWeapon_IsCustom] = true;
		data[SelectWeapon_CustomId] = weapon;
	}

	if (!found)
	{
		log_amx("Weapon, knife or grenade '%s' not found", handle);
		return -1;
	}

	if (data[SelectWeapon_IsCustom])
	{
		item = rg_give_custom_item(iPlayer, data[SelectWeapon_Reference], GT_DROP_AND_REPLACE, data[SelectWeapon_CustomId]);

		if (!is_nullent(item))
		{
			new maxAmmo1 = rg_get_iteminfo(item, ItemInfo_iMaxAmmo1);

			if (maxAmmo1 != -1)
			{
				new ammoType = get_member(item, m_Weapon_iPrimaryAmmoType);

				if (ammoType != -1)
					set_member(iPlayer, m_rgAmmo, maxAmmo1, ammoType);
			}

			new maxAmmo2 = rg_get_iteminfo(item, ItemInfo_iMaxAmmo2);

			if (maxAmmo2 != -1)
			{
				new ammoType = get_member(item, m_Weapon_iSecondaryAmmoType);

				if (ammoType != -1)
					set_member(iPlayer, m_rgAmmo, maxAmmo2, ammoType);
			}
		}
	}
	else
	{
		item = rg_give_item(iPlayer, data[SelectWeapon_Reference], GT_DROP_AND_REPLACE);

		if (!is_nullent(item))
		{
			if (rg_get_iteminfo(item, ItemInfo_iMaxClip) != -1)
			{
				new WeaponIdType:weaponId = get_member(item, m_iId);

				set_member(iPlayer, m_rgAmmo, rg_get_weapon_info(weaponId, WI_MAX_ROUNDS), rg_get_weapon_info(weaponId, WI_AMMO_TYPE));
			}
		}
	}
}