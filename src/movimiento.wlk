import wollok.game.*
import link.*
object movimiento {
    var property upPressed = false
    var property downPressed = false
    var property leftPressed = false
    var property rightPressed = false

	method configurarFlechas(visual) {
		keyboard.up().onPressDo { self.mover(arriba, visual) link.orientacion(1) link.giro() upPressed = true}
		keyboard.down().onPressDo { self.mover(abajo, visual) link.orientacion(0) link.giro() downPressed = true}
		keyboard.left().onPressDo { self.mover(izquierda, visual) link.orientacion(3) link.giro() leftPressed = true}
		keyboard.right().onPressDo { self.mover(derecha, visual) link.orientacion(2) link.giro() rightPressed = true}
	    
		keyboard.up().onReleaseDo   { upPressed = false }
        keyboard.down().onReleaseDo { downPressed = false }
        keyboard.left().onReleaseDo { leftPressed = false }
        keyboard.right().onReleaseDo{ rightPressed = false }

	}

	method mover(direccion, link) {
		link.position(direccion.siguiente(link.position()))
	}

    method moverContinuo(link) {
        if (upPressed)    { self.mover(arriba, link) }
        if (downPressed)  { self.mover(abajo, link) }
        if (leftPressed)  { self.mover(izquierda, link) }
        if (rightPressed) { self.mover(derecha, link) }
    }
}

object arriba    { method siguiente(pos) = pos.up(1)}
object abajo     { method siguiente(pos) = pos.down(1) }
object izquierda { method siguiente(pos) = pos.left(1) }
object derecha   { method siguiente(pos) = pos.right(1) }