# [AMX] ReZombiePlague Custom **[AmxModX Studio](https://github.com/AMXModX-Studio)**
![](https://img.shields.io/badge/AmxModX-1.9-blue)
![](https://img.shields.io/badge/ReAPI-green)
![](https://img.shields.io/badge/Mode-ReZP-orange)
![Logo](https://sun9-5.userapi.com/impf/La_mReF-841oH0rOhQzmOlPV0Yf-TVy6b34RbA/UPLS7VJqX-I.jpg?size=1920x768&quality=95&crop=0,0,1920,767&sign=ba2e47bab5ec069fb0f883bebeee90cd&type=cover_group)
+ **Developer**: [NightMira](https://github.com/NightMira)
+ **Cost**: 300
+ **Name**: ReZombiePlague 
+ **Client**: [Алексей Артеев](https://vk.com/id309432368)

## Technical Task
***Description (Clent)*** 
> [Task](Task.json)

## ***Check List***
- [ ] **Round Start**
- - [ ] **Give Money**
- - - [ ] **VIP** ***300***
- - - [ ] **ADMIN** ***500***
- - [ ] **Buy Menu**
> Как в обычной 1.6 только без скорострелок пулеметов дробошей и авика
- [ ] **Menu**
- - [ ] **Main**
- - - [ ] **Shop**
- - - - [ ] **Items** ***(Human)***
- - - - - [ ] **VSK-94**
- - - - - [ ] **AWP**
- - - - - [ ] **AK-47**
- - - - - [ ] **M4A4**
- - - - - [ ] **Armor**
- - - - - [ ] **CROW-11**
- - - - - [ ] **AK-47 Black Paladin**
- - - - - [ ] **Froze Nade**
- - - - - [ ] **Fire Nade**
- 

<!--
	"Menu": {
		"Main": {
			"1. Магазин": { 
				/////
					"9. Граната Огненная": [
						"3 на человека",
						"2 пака"
					],
					"10. Граната Анти-дот": [
						"100 паков",
						"1 на человека",
						"2 на команду"
					],
					"11. Граната Разрывная": [
						"урон 2к HP",
						"100 паков",
						"1 на человека",
						"2 на команду)"
					]
				},
				"за зомби": {
					"1. Граната вирус": [ 
						"50 паков",
						"1 команду"
					],
					"2. Анти дот": [ 
						"30 паков",
						"2 на команду"
					],
					"3. Бешенство": [
						"не проходит урон", 
						"1 на человека за раунд", 
						"10 паков"
					],
					"4. Граната": [
						"Подбрасывает в воздух",
						"1 пак"
					]
				}
			},
			"2. Сменить класс зомби": {
				"1. Обычный": "2500 HP",
				"2. Жирный": "3200 HP",
				"3. Быстрый": [
					"2500 HP", 
					"доп скорость"
				],
				"4. Прыгун": [ 
					"2500 HP", 
					"двойной прыжок"
				],
				"5. Шаман": [
					"VIP",
					"2500 HP"
				],
				"6. Ящерица": [
					"ADMIN",
					"доп скорость",
					"двойной прыжок",
					"3200 HP"
				]
			},
			"3. Выбрать нож": {
				"1. Игрок": "Отдача",
				"2. Игрок": "Гравитация",
				"3. Игрок": "Скорость",
				"4. Vip": [
					"топор",
					"доп скорость"
				],
				"5. Admin": [ 
					"топор",
					"доп скорость",
					"гравитация"
				]
			},
			"4. VIP": [
				"1. Взять 50 паков",
				"2. Взять Арбалет",
				"3. Взять Плазмо-Ган",
				"Все предметы из меню можно брать только 1-дин раз за карту"
			],
			"5. Админ Меню": [
				"Кик",
				"Бан",
				"Мут",
				"Смена карты"
			],
			"6. Голосование за смену карты":"",
			"7. Купить привилегию - тут сайт":"",
			"8. Правила": {
				"1. Текстуры": "кик повторение нарушения бан 30 минут)",
				"2. Не кикать и не банить игроков без причины": [
					"бан 1 день",
					"снятие привилегии"
				],
				"3. Микрофон 16+": "",
				"4. Не оскорблять игроков":"",
				"5. За использование читов бан":"",
				"6 Тим с зомби бан 30 минут":""
			}
		}
	},
	"Game Rule": {
		"Name": "Astrall",
		"Donat": {
			"у них двойной прыжок и парашют":"",
			"VIP": [
				"250 r/m",
				"топор доп скорость", 
				"Отдельная модель VIP",
				"Отдельный класс зомби",
				"Префикс VIP",
				"Иммунитет от автокика ( анти AFK )",
				"Доступ к /voteban",
				"Иммунитет от /voteban"
			],
			"ADMIN": [
				"500 r/m",
				"топор доп скорость и гравитация",
				"админ меню",
				"Отдельная модель ADMIN",
				"Отдельный класс зомби",
				"Префикс ADMIN",
				"Иммунитет от автокика ( анти AFK )",
				"Доступ к /voteban",
				"Иммунитет от /voteban"
			]
		},
		"Award": {
			"За заражение человека": "2 пака",
			"за убийство зомби": "2 пака",
			"за 500 урона по зомби": "1 пак"
		},
		"Modes": {
			"Немезида": "15000 HP",
			"Выживший": "3000 HP"
		}
	},
	"Resources": {
		"Модель для Арбалета": "https://cspromogame.ru/gunmodels/sg-1/arbalest",
		"Зомби ящер(для админов)": 
		"https://files.csupdate.ru/load/zombie_models/model_zombi_alien_angel_dlja_cs_1_6/67-1-0-1882 Зомби прыгун - https://beni-cs.pro/vse-dlya-zombi-servera-cs-16/modeli-zombi/1853-cs-16-zm-model-zombi-hunter-white.html Обычный зомби - https://beni-cs.pro/vse-dlya-zombi-servera-cs-16/modeli-zombi/1813-cs-16-zm-model-zombi-panic-zombie.html Быстрый зомби - https://beni-cs.pro/vse-dlya-zombi-servera-cs-16/modeli-zombi/1805-cs-16-zm-model-zombi-rose.html Жирный зомби - https://beni-cs.pro/vse-dlya-zombi-servera-cs-16/modeli-zombi/1826-cs-16-zm-model-zombi-heavy-black.html Зомби для випов(шаман) - https://beni-cs.pro/vse-dlya-zombi-servera-cs-16/modeli-zombi/1817-cs-16-zm-model-zombi-chernyy-shaman.html",
		"Нож для игроков(Скорость)":
		"https://files.csupdate.ru/load/knifes/model_nozha_flash_dlja_cs_1_6/42-1-0-949",
		"Нож для админов":
		"https://files.csupdate.ru/load/knifes/model_nozha_thanatos_9_reskin_dlja_cs_1_6/42-1-0-1035",
		"Нож для випов":
		"https://files.csupdate.ru/load/knifes/model_nozha_axe_hammer_dlja_cs_1_6/42-1-0-875",
		"Нож гравитация":
		"https://files.csupdate.ru/load/knifes/model_nozha_thanatos_sword_dlja_cs_1_6/42-1-0-786",
		"Нож отдача":
		"https://files.csupdate.ru/load/knifes/model_nozha_storm_sword_dlja_cs_1_6/42-1-0-661",
		"Скин для випов":
		"https://all-cs.ru/cs16/player-skins/ct/neo.html",
		"Скин для админов":
		"https://all-cs.ru/cs16/player-skins/terrorists/succubus.html",
		"Скин на немезиду":
		"https://files.csupdate.ru/load/zombie_models/model_zombi_heavy_zombie_light_dlja_cs_1_6/67-1-0-1647",
		"Скин на выжившего":
		"https://all-cs.ru/cs16/player-skins/terrorists/red-scarf.html",
		"Скин на калаш(с магзина)":
		"https://all-cs.ru/cs16/weapon-skins/ak-47/ak-47-tron.html",
		"Скин на эмку(с магазина)":
		"https://all-cs.ru/cs16/weapon-skins/m4a1/default-m4a1-icarus-fell.html",
		"Скин на авик(с магазина)":
		"https://all-cs.ru/cs16/weapon-skins/awp/default-awp-rave.html",
		"Скин на гранаты":
		"https://all-cs.ru/cs16/weapon-skins/grenades/tron-grenade-pack.html",
		"Скин на гранату анти дот":
		"https://all-cs.ru/cs16/weapon-skins/grenades/holy-grenade.html",
		"Скин на гранату разрывную":
		"https://all-cs.ru/cs16/weapon-skins/grenades/aura-grenade.html",
		"Скин на гранату вирус":
		"https://all-cs.ru/cs16/weapon-skins/grenades/umbrella-antidote-grenade.html",
		"AK-47 Black Paladin":
		"https://all-cs.ru/cs16/weapon-skins/ak-47/ak-47-paladin.html",
		"CROW-11":
		"https://all-cs.ru/cs16/weapon-skins/xm1014/crow-11.html",
		"VSK-94":
		"https://cs-mod.ru/load/modeli_oruzhija_dlja_cs_1_6/sig_550/model_vsk_94_iz_cso_dlja_cs_1_6/174-1-0-69"
	},
	"Map List": [
		"zm_dusty_jw",
		"zm_dusty_zone_mx",
		"zm_2day_2",
		"zm_dust2_2k15",
		"zm_dust_undead",
		"zm_fun_world_2",
		"zm_kill_duster",
		"zm_virus_t",
		"zm_gbox7",
		"zm_biohazard_base_mx",
		"zm_fdust2x2",
		"zm_dust2_2x2_fixed",
		"zm_zero_blood",
		"zm_2day",
		"zm_gbox5"
	]
}-->

## Change Log
+ 