import wollok.game.*

object link {
    var property nombre = "Link"
	var property position = game.at(8, 4)
    var property image = "link1.png"
    var property orientacion = 1
				//Direcciones:
					var property arriba = 0
					var property abajo = 1
					var property izquierda = 2
					var property derecha = 3


method giro(){
	
	if (orientacion == arriba){
		image = "link1.png"
	}
				
	if (orientacion == abajo){
		image = "link2.png"
	}
			
	if (orientacion == izquierda){
		image = "link3.png"
	}
				
	if (orientacion == derecha){
		image = "link4.png"
	}
}
}
