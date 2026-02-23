extends Control

var cards = [11,2,3,4,5,6,7,8,9,10,10,10,10]

var your_cards = []
var comp_cards = []

var final_you = 0
var final_comp = 0
var game_active = false

func _ready():
	$TitleLabel.text = "BLACKJACK"
	$InfoLabel.text = "Hit GO to Play"
	$HitButton.hide()
	$StandButton.hide()
	$ReplayButton.hide()



func deal_cards():
	your_cards = [draw_card(), draw_card()]
	comp_cards = [draw_card(), draw_card()]

	final_you = calculate_score(your_cards)
	final_comp = calculate_score(comp_cards)

	if final_comp < 17:
		comp_cards.append(draw_card())
		final_comp = calculate_score(comp_cards)
	

func end_game():
	game_active = false
	$HitButton.hide()
	$StandButton.hide()
	$ReplayButton.show()

	var result = ""

	if final_you > 21:
		result = "== BUST =="
	elif final_comp > 21:
		result = "== OPPONENT BUSTED, YOU WIN =="
	elif final_comp > final_you:
		result = "== YOU LOSE =="
	elif final_comp == final_you:
		result = "== IT'S A DRAW =="
	else:
		result = "== YOU WIN =="

	$ResultLabel.text = result
	$ComputerLabel.text = "Computer Cards: %s | Score: %d" % [comp_cards, final_comp]

func draw_card():
	return cards[randi() % cards.size()]

func calculate_score(hand):
	var total = 0
	for card in hand:
		total += card
	return total

func update_ui():
	$PlayerLabel.text = "Your Cards: " + str(your_cards) + " | Score: " + str(final_you)
	$ComputerLabel.text = "Computer First Card: " + str(comp_cards[0])
	$ResultLabel.text = "Game in progress..."


func _on_go_button_pressed() -> void:
	game_active = true
	deal_cards()
	update_ui()

	$GoButton.hide()
	$HitButton.show()
	$StandButton.show()
# Replace with function body.


func _on_hit_button_pressed() -> void:
	if not game_active:
		return

	your_cards.append(draw_card())
	final_you = calculate_score(your_cards)
	update_ui()

	if final_you > 21:
		end_game()


func _on_stand_button_pressed() -> void:
	end_game()


func _on_replay_button_pressed() -> void:
	get_tree().reload_current_scene()
