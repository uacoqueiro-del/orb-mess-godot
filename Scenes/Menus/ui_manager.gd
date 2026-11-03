class_name UIManager
extends CanvasLayer

@export var main_menu: MainMenu
@export var level_select: LevelSelect
@onready var credits_screen: Control = %CreditsScreen
@export var back_button: Button = null

func _ready() -> void:
	main()

func main():
	back_button.hide()
	main_menu.visible = true
	level_select.visible = false
	credits_screen.visible = false

func lv_select():
	back_button.show()
	level_select.visible = true
	main_menu.visible = false

func credits():
	back_button.show()
	credits_screen.visible = true
	main_menu.visible = false


func back_button_pressed() -> void:
	main()
