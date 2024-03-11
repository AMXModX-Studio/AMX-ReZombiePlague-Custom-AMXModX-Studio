#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>
#include <rezp_util>

#define WEAPON(%0) "weapon_%0"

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

	for(new i = VSK; i < MAX_WEAPON; i++) {
		rz_weapon_create(WEAPON_CLASS[i], WEAPON_REFERENCE[i]);
	}
	//GetModel();
}

public plugin_init()
{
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