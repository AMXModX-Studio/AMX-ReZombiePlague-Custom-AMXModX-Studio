#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>
#include <util_tempentities>

new const AK47_REFERENCE[] = "weapon_ak47";
new const AK47_VIEW_MODEL[] = "models/zombie_plague/ak47test/v_ak47test.mdl";
new const AK47_PLAYER_MODEL[] = "models/zombie_plague/ak47test/p_ak47test.mdl";
new const AK47_WORLD_MODEL[] = "models/zombie_plague/ak47test/w_ak47test.mdl";

new g_iWeapon_Ak47;

public plugin_precache() {
	register_plugin("[ReZP] Weapon: Ak-47", REZP_VERSION_STR, "fl0wer");

	new item = rz_item_create("weapon_customak47");

	rz_item_set(item, RZ_ITEM_NAME, "AK47");
	rz_item_set(item, RZ_ITEM_COST, 0);

	g_iWeapon_Ak47 = rz_weapon_create("weapon_customak47", AK47_REFERENCE);
	
	rz_weapon_set(g_iWeapon_Ak47, RZ_WEAPON_VIEW_MODEL, AK47_VIEW_MODEL);
	rz_weapon_set(g_iWeapon_Ak47, RZ_WEAPON_PLAYER_MODEL, AK47_PLAYER_MODEL);
	rz_weapon_set(g_iWeapon_Ak47, RZ_WEAPON_WORLD_MODEL, AK47_WORLD_MODEL);
}

public rz_items_select_post(id, item) {
	new name[RZ_MAX_LANGKEY_LENGTH];
	rz_item_get(item, RZ_ITEM_HANDLE, name, charsmax(name));
	new weapon = rz_weapons_find(name);
	new ref[RZ_MAX_REFERENCE_LENGTH];
	rz_weapon_get(weapon, RZ_WEAPON_REFERENCE, ref, charsmax(ref));
	item = rg_give_custom_item(id, ref, GT_APPEND, weapon);
	if (!is_nullent(item)) {
		new maxAmmo1 = rg_get_iteminfo(item, ItemInfo_iMaxAmmo1);

		if (maxAmmo1 != -1)
		{
			new ammoType = get_member(item, m_Weapon_iPrimaryAmmoType);

			if (ammoType != -1)
				set_member(id, m_rgAmmo, maxAmmo1, ammoType);
		}

		new maxAmmo2 = rg_get_iteminfo(item, ItemInfo_iMaxAmmo2);

		if (maxAmmo2 != -1)
		{
			new ammoType = get_member(item, m_Weapon_iSecondaryAmmoType);

			if (ammoType != -1)
				set_member(id, m_rgAmmo, maxAmmo2, ammoType);
		}
	}
}#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>
#include <util_tempentities>

new const AK47_REFERENCE[] = "weapon_ak47";
new const AK47_VIEW_MODEL[] = "models/zombie_plague/ak47test/v_ak47test.mdl";
new const AK47_PLAYER_MODEL[] = "models/zombie_plague/ak47test/p_ak47test.mdl";
new const AK47_WORLD_MODEL[] = "models/zombie_plague/ak47test/w_ak47test.mdl";

new g_iWeapon_Ak47;

public plugin_precache()
{
	register_plugin("[ReZP] Weapon: Ak-47", REZP_VERSION_STR, "fl0wer");

	new item = rz_item_create("weapon_customak47");

	rz_item_set(item, RZ_ITEM_NAME, "AK47");
	rz_item_set(item, RZ_ITEM_COST, 0);

	g_iWeapon_Ak47 = rz_weapon_create("weapon_customak47", AK47_REFERENCE);
	
	rz_weapon_set(g_iWeapon_Ak47, RZ_WEAPON_VIEW_MODEL, AK47_VIEW_MODEL);
	rz_weapon_set(g_iWeapon_Ak47, RZ_WEAPON_PLAYER_MODEL, AK47_PLAYER_MODEL);
	rz_weapon_set(g_iWeapon_Ak47, RZ_WEAPON_WORLD_MODEL, AK47_WORLD_MODEL);
}

public plugin_init()
{

}

public rz_items_select_post(id, item)
{
	new name[RZ_MAX_LANGKEY_LENGTH];
	rz_item_get(item, RZ_ITEM_HANDLE, name, charsmax(name));
	new weapon = rz_weapons_find(name);
	log_amx("SniperAwp Find %i", weapon);
	new ref[RZ_MAX_REFERENCE_LENGTH];
	rz_weapon_get(weapon, RZ_WEAPON_REFERENCE, ref, charsmax(ref));
	item = rg_give_custom_item(id, ref, GT_APPEND, weapon);
	if (!is_nullent(item)) {
		new maxAmmo1 = rg_get_iteminfo(item, ItemInfo_iMaxAmmo1);

		if (maxAmmo1 != -1)
		{
			new ammoType = get_member(item, m_Weapon_iPrimaryAmmoType);

			if (ammoType != -1)
				set_member(id, m_rgAmmo, maxAmmo1, ammoType);
		}

		new maxAmmo2 = rg_get_iteminfo(item, ItemInfo_iMaxAmmo2);

		if (maxAmmo2 != -1)
		{
			new ammoType = get_member(item, m_Weapon_iSecondaryAmmoType);

			if (ammoType != -1)
				set_member(id, m_rgAmmo, maxAmmo2, ammoType);
		}
	}
}