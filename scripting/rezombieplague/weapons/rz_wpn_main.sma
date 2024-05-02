#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>
#include <rezp_util>

#define WEAPON(%0) "weapon_%0"

new g_iClass_Human;

new g_iItem_SniperAwp;

new const WEAPON_REFERENCE[][] = {
	"weapon_sg550",
	"weapon_awp",
	"weapon_ak47",
	"weapon_m4a1",
	"weapon_xm1014",
	"weapon_ak47"
};


new const WEAPON_CLASS[][] = {
	"weapon_vsk",
	"weapon_shop_awp",
	"weapon_shop_ak47",
	"weapon_m4a4",
	"weapon_crow11",
	"weapon_ak47bp"
};

new const WEAPON_NAME[][] = {
	"VSK-94",
	"AWP",
	"AK-47",
	"M4A4",
	"CROW-11",
	"AK-47 Black Paladin"
};

enum _: {
	VSK = 0,
	AWP,
	AK47,
	M4A4,
	CROW11,
	AK47BP,
	MAX_WEAPON
};

public plugin_precache()
{
	register_plugin("[ReZP] Custom Weapons", REZP_VERSION_STR, "NightMira");

	RZ_CHECK_CLASS_EXISTS(g_iClass_Human, "class_human");

	for(new i = VSK; i < MAX_WEAPON; i++) {
		rz_weapon_create(WEAPON_CLASS[i], WEAPON_REFERENCE[i]);
	}
	new item = g_iItem_SniperAwp = rz_item_create("weapon_sniperawp");

	rz_item_set(item, RZ_ITEM_NAME, "SniperAwp");
	rz_item_set(item, RZ_ITEM_COST, 1);
}

public plugin_init()
{
}

public rz_items_select_pre(id, item)
{
	if (item != g_iItem_SniperAwp)
		return RZ_CONTINUE;

	if (rz_player_get(id, RZ_PLAYER_CLASS) != g_iClass_Human)
		return RZ_BREAK;

	return RZ_CONTINUE;
}

public rz_items_select_post(id, item)
{
	if(item == g_iItem_SniperAwp) {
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
		log_amx("SniperAwp Give %s", name);
	}
}

GetModel() {
	new text[128], len;

	add_formatex("models/zombie_plague/");
	
	// VSK
	add_formatex("v_%s.mdl", WEAPON_REFERENCE[VSK]);
	precache_model(text);
	format(text, 0, "");
	add_formatex("models/zombie_plague/");
	add_formatex("w_%s.mdl", WEAPON_REFERENCE[VSK]);
	precache_model(text);
	format(text, 0, "");
}