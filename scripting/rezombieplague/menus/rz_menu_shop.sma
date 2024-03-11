#pragma semicolon 1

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