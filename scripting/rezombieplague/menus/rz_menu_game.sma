#pragma semicolon 1

#include <amxmodx>
#include <hamsandwich>
#include <reapi>
#include <rezp>

const ADMINMENU_FLAGS = ADMIN_MENU;

new g_iMenu_Game;

new const GAME_MENU_ID[] = "RZ_GameMenu";

public plugin_init()
{
	register_plugin("[ReZP] Menu: Game", REZP_VERSION_STR, "fl0wer");

	new const cmds[][] = { "chooseteam", "gamemenu", "say /menu" };

	for (new i = 0; i < sizeof(cmds); i++)
		register_clcmd(cmds[i], "@Command_GameMenu");

	g_iMenu_Game = register_menuid(GAME_MENU_ID);
	register_menucmd(g_iMenu_Game, 1023, "@HandleMenu_Game");
}

@Command_GameMenu(id)
{
	if (is_nullent(id))
		return PLUGIN_CONTINUE;
	
	if (get_member(id, m_iJoiningState) != JOINED)
		return PLUGIN_CONTINUE;

	new menu, keys;
	get_user_menu(id, menu, keys);

	if (menu != g_iMenu_Game)
		GameMenu_Show(id);
	else
		MENU_CLOSE(id);

	return PLUGIN_HANDLED;
}

GameMenu_Show(id)
{
	new bool:warmup = rz_game_is_warmup();
	new isAlive = is_user_alive(id);
	new keys;
	new len;
	new text[MAX_MENU_LENGTH];

	SetGlobalTransTarget(id);

	add_formatex("\yAstrall^n");
	add_formatex("\y%l^n^n", "RZ_MENU_GAME_TITLE");

	
	if (get_member(id, m_iTeam) == TEAM_CT) {
		if (!warmup && isAlive) {
			add_formatex("\r1. \w%l^n", "RZ_MENU_GAME_SHOP_CT");
			keys |= MENU_KEY_1;
		}
		else add_formatex("\d1. %l^n", "RZ_MENU_GAME_SHOP_CT");

	}
	else if (get_member(id, m_iTeam) == TEAM_TERRORIST) {
		if (!warmup && isAlive) {
			add_formatex("\r1. \w%l^n", "RZ_MENU_GAME_SHOP_TT");
			keys |= MENU_KEY_1;
		}
		else add_formatex("\d1. %l^n", "RZ_MENU_GAME_SHOP_TT");
	}
	
	new defaultTrClass = rz_class_get_default(TEAM_TERRORIST, false);
	new name[32];

	rz_class_get(defaultTrClass, RZ_CLASS_NAME, name, charsmax(name));

	add_formatex("\r2. \w%l^n", "RZ_MENU_GAME_CHOOSE_SUBCLASS", name);
	keys |= MENU_KEY_2;

	add_formatex("\r3. \w%l^n", "RZ_MENU_GAME_CHOOSE_KNIFE");
	keys |= MENU_KEY_3;
	if (get_user_flags(id) & ADMIN_LEVEL_H) {
		add_formatex("\r4. \w%l^n", "RZ_MENU_GAME_VIP");
		keys |= MENU_KEY_4;
	}
	else add_formatex("\d4. %l^n", "RZ_MENU_GAME_VIP");

	if (get_user_flags(id) & ADMINMENU_FLAGS)
	{
		add_formatex("\r5. \w%l^n", "RZ_MENU_GAME_ADMIN");
		keys |= MENU_KEY_5;
	}
	else
		add_formatex("\d5. %l^n", "RZ_MENU_GAME_ADMIN");

	add_formatex("\r6. \w%l^n", "RZ_MENU_GAME_MAP_VOTE");
	keys |= MENU_KEY_6;
	add_formatex("\r7. \w%l^n", "RZ_MENU_GAME_BUY_DONATE", "RZ_MENU_GAME_BUY_DONATE_SITE");
	keys |= MENU_KEY_7;
	add_formatex("\r8. \w%l^n", "RZ_MENU_GAME_RULES");
	keys |= MENU_KEY_8;

	add_formatex("^n\r0. \w%l", "RZ_CLOSE");
	keys |= MENU_KEY_0;

	show_menu(id, keys, text, -1, GAME_MENU_ID);
}

@HandleMenu_Game(id, key)
{
	if (key == 9)
		return PLUGIN_HANDLED;
	
	switch (key)
	{
		case 0:
		{
			amxclient_cmd(id, "shop");
		}
		case 1:
		{
			amxclient_cmd(id, "zombie");
		}
		case 2:
		{
			amxclient_cmd(id, "knife");
		}
		case 3:
		{
			if (get_user_flags(id) & ADMIN_LEVEL_H)
			{
				amxclient_cmd(id, "vip");
			}
		}
		case 4: {
			if(get_user_flags(id) & ADMINMENU_FLAGS) {
				amxclient_cmd(id, "admin");
			}
		}
		case 5: amxclient_cmd(id, "rtv");
		case 7: amxclient_cmd(id, "rules");
	}
	
	return PLUGIN_HANDLED;
}
