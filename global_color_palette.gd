extends Node

enum Couleur {BLEU, ROUGE, VERT, JAUNE}

var couleurs := {
	Couleur.BLEU: Color(0.2, 0.4, 1.0),
	Couleur.ROUGE: Color(1.0, 0.2, 0.2),
	Couleur.VERT: Color(0.2, 1.0, 0.4),
	Couleur.JAUNE: Color(1.0, 1.0, 0.2)
}

func next_color(current_color: Couleur) -> Couleur:
	if current_color == Couleur.BLEU:
		return Couleur.ROUGE
	elif current_color == Couleur.ROUGE:
		return Couleur.VERT
	elif current_color == Couleur.VERT:
		return Couleur.JAUNE
	else:
		return Couleur.BLEU

func get_color(couleur: Couleur) -> Color:
	return couleurs.get(couleur, Color.WHITE)
	
func get_random_color() -> Color:
	return couleurs.get(get_random_color_value(), get_color(Couleur.BLEU))
	
func get_random_color_value() -> Couleur:
	return Couleur.values().pick_random()
