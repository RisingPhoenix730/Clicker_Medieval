extends Node

@export var lumber : Label
@export var wheat : Label
@export var stone : Label
@export var smiths : Label
@export var merchants : Label
@export var farmerCD : float = 1.0
@export var minerCD : float = 1.0
@export var smithCD : float = 1.0
@export var merchCD : float = 1.0

@onready var lumberCount: int = 0
@onready var wheatCount: int =  0
@onready var stoneCount: int =  0
@onready var smithCount: int =  0
@onready var coinCount: int =  0

@onready var farmerLabel : Label = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/WheatProgress/FarmerLabel
@onready var minerLabel : Label = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/MinerProgress/MinerLabel
@onready var blacksmithLabel : Label = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/BlacksmithProgress/BlacksmithLabel
@onready var merchLabel : Label = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/MerchantProgress/MerchantLabel

@onready var farmer_timer: Timer = $CanvasLayer/TextureRect/FarmerTimer
@onready var miner_timer: Timer = $CanvasLayer/TextureRect/MinerTimer
@onready var blacksmith_timer: Timer = $CanvasLayer/TextureRect/BlacksmithTimer
@onready var merchant_timer: Timer = $CanvasLayer/TextureRect/MerchantTimer

@onready var wheat_progress: TextureProgressBar = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/WheatProgress
@onready var miner_progress: TextureProgressBar = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/MinerProgress
@onready var blacksmith_progress: TextureProgressBar = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/BlacksmithProgress
@onready var merchant_progress: TextureProgressBar = $CanvasLayer/TextureRect/PanelContainer/VBoxContainer/MerchantProgress

var has_space = true
var has_mines = true
var has_ore = true
var has_market = true

func _ready() -> void:
	farmerLabel.hide()
	minerLabel.hide()
	blacksmithLabel.hide()
	merchLabel.hide()
	farmer_timer.wait_time = farmerCD
	miner_timer.wait_time = minerCD
	blacksmith_timer.wait_time = smithCD
	merchant_timer.wait_time = merchCD
	
	set_process(false)
	pass


func _process(delta):
	farmerLabel.text = "%3.1f" % farmer_timer.time_left
	minerLabel.text = "%3.1f" % miner_timer.time_left
	blacksmithLabel.text = "%3.1f" % blacksmith_timer.time_left
	merchLabel.text = "%3.1f" % merchant_timer.time_left
	wheat_progress.value = int((farmer_timer.time_left / farmerCD) * 100)
	miner_progress.value = int((miner_timer.time_left / minerCD) * 100)
	blacksmith_progress.value = int((blacksmith_timer.time_left / smithCD) * 100)
	merchant_progress.value = int((merchant_timer.time_left / merchCD) * 100)


func _on_player_click_pressed() -> void:
	set_process(true)
	land_sold()
	if wheatCount >= 2:
		pop_growth()
	if stoneCount >= 1:
		develop_mines()
	blacksmithLabel.show()
	merchLabel.show()

func land_sold() -> void:
	lumberCount += 1
	lumber.text = "x %d" % lumberCount
	if lumberCount > 9 && lumberCount % 10 == 0:
		wheatCount += 1
		wheat.text = "x %d" % wheatCount
	if wheatCount > 49 && wheatCount % 20 == 0:
		stoneCount += 1
		stone.text = "x %d" % stoneCount


func pop_growth() -> void:
	if has_space:
		has_space = false
		farmer_timer.start()
	farmerLabel.show()
	pass


func develop_mines() -> void:
	if has_mines:
		has_mines = false
		miner_timer.start()
	minerLabel.show()


func _on_farmer_timeout() -> void:
	wheatCount += 1
	wheat.text = "x %d" % wheatCount
	has_space = true
	if wheatCount == 50:
		stoneCount += 1
		stone.text = "x %d" % stoneCount
		develop_mines()
	pop_growth()
	pass # Replace with function body.


func _on_miner_timeout() -> void:
	stoneCount += 1
	stone.text = "x %d" % stoneCount
	has_mines = true
	develop_mines()
	pass # Replace with function body.


func _on_blacksmith_timeout() -> void:
	pass # Replace with function body.


func _on_merchant_timeout() -> void:
	pass # Replace with function body.
