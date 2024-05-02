#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>
#include <util_tempentities>

new const CROW_REFERENCE[] = "weapon_xm1014";
new const CROW_VIEW_MODEL[] = "models/zombie_plague/awptest/v_awptest.mdl";
new const CROW_PLAYER_MODEL[] = "models/zombie_plague/awptest/p_awptest.mdl";
new const CROW_WORLD_MODEL[] = "models/zombie_plague/awptest/w_awptest.mdl";

new g_iWeapon_CROW;

public plugin_precache() {
	register_plugin("[ReZP] Weapon: CROW-11", REZP_VERSION_STR, "fl0wer");

	new item = rz_item_create("weapon_customcrow11");

	rz_item_set(item, RZ_ITEM_NAME, "CROW11");
	rz_item_set(item, RZ_ITEM_COST, 0);

	g_iWeapon_CROW = rz_weapon_create("weapon_customcrow11", CROW_REFERENCE);
	
	rz_weapon_set(g_iWeapon_CROW, RZ_WEAPON_VIEW_MODEL, CROW_VIEW_MODEL);
	rz_weapon_set(g_iWeapon_CROW, RZ_WEAPON_PLAYER_MODEL, CROW_PLAYER_MODEL);
	rz_weapon_set(g_iWeapon_CROW, RZ_WEAPON_WORLD_MODEL, CROW_WORLD_MODEL);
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
}