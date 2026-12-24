extends Node2D

const BOT_COUNT = 10

var selected_hero = "Титан"
var player_health = 100
var player_ammo = 10
var coins = 0
var bots = []

var heroes = {
	"Титан": {
		"health": 200,
		"damage": 35,
		"speed": 150
	},
	"Нова": {
		"health": 100,
		"damage": 25,
		"speed": 230
	},
	"Робо": {
		"health": 130,
		"damage": 20,
		"speed": 180
	},
	"Фантом": {
		"health": 110,
		"damage": 40,
		"speed": 220
	},
	"Снайпер": {
		"health": 90,
		"damage": 60,
		"speed": 160
	},
	"Вектор": {
		"health": 140,
		"damage": 30,
		"speed": 175
	},
	"Пиро": {
		"health": 120,
		"damage": 30,
		"speed": 190
	},
	"Айс": {
		"health": 125,
		"damage": 25,
		"speed": 170
	},
	"Кибер": {
		"health": 115,
		"damage": 35,
		"speed": 200
	}
}

func _ready():
	randomize()
	create_bots()
	queue_redraw()

func create_bots():
	bots.clear()

	for i in range(BOT_COUNT):
		bots.append({
			"position": Vector2(
				randf_range(80, 700),
				randf_range(80, 500)
			),
			"health": 100
		})

func _draw():
	draw_rect(
		Rect2(0, 0, 800, 600),
		Color(0.04, 0.06, 0.12)
	)

	# Арена
	draw_rect(
		Rect2(30, 30, 740, 540),
		Color(0.08, 0.12, 0.20),
		false,
		4
	)

	# Игрок
	draw_circle(Vector2(400, 300), 22, Color.CYAN)
	draw_string(
		ThemeDB.fallback_font,
		Vector2(370, 265),
		selected_hero,
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		16,
		Color.WHITE
	)

	# Боты
	for bot in bots:
		if bot["health"] > 0:
			draw_circle(
				bot["position"],
				17,
				Color.RED
			)

	# Информация
	draw_string(
		ThemeDB.fallback_font,
		Vector2(45, 25),
		"БУЛЬБА STARS",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		22,
		Color.CYAN
	)

	draw_string(
		ThemeDB.fallback_font,
		Vector2(45, 555),
		"Здоровье: " + str(player_health)
		+ "   Патроны: " + str(player_ammo)
		+ "   Монеты: " + str(coins),
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		18,
		Color.WHITE
	)
