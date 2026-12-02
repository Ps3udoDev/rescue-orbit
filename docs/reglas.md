# Reglas de Órbita de Rescate (borrador vivo)

> Copiado de PLAN_DE_DESARROLLO.md, sección 1. Este archivo es el que se edita a partir de ahora.
> **Implementado en la semana 1:** cápsula en órbita, escudo, fragmento ligero, fragmento pesado (se divide), integridad 3 y reinicio al perder. La energía se acumula, pero todavía no se gasta.


Este es el borrador que hay que validar. Todo es propio: nada de cañones, rocas numeradas, castillos ni nombres del referente.

**Fantasía:** eres el anillo protector de una cápsula de rescate que orbita una estación durante una tormenta de fragmentos.

**Pantalla:** vertical (retrato). La estación está en el centro; la cápsula gira despacio a su alrededor en una órbita fija.

**Control (un solo dedo):**
- Arrastrar el dedo (o el ratón) hace que el **arco del escudo** gire alrededor de la cápsula y apunte hacia el dedo.
- En PC también se puede usar A/D o las flechas para girarlo.
- Botón de habilidad (tocar en la zona inferior o pulsar Espacio): gasta energía.

**Amenazas:** fragmentos que llegan desde los bordes siguiendo trayectorias.
1. **Fragmento pesado**: lento y grande. Al golpear el escudo **se parte en 2 fragmentos ligeros** que salen desviados. Si no lo bloqueas, la destrucción te crea más peligro (esta es la tensión heredada del principio abstracto).
2. **Fragmento ligero**: pequeño y rápido. Se destruye al tocar el escudo.
3. **Fragmento en espiral**: describe una curva alrededor de la estación. Obliga a leer la trayectoria en lugar de reaccionar en línea recta.

**Energía (la decisión central):**
- Cada bloqueo da energía.
- La energía se gasta en **una de dos cosas**: ensanchar el escudo unos segundos (defensa) o lanzar un **pulso de limpieza** que destruye todo lo que esté cerca (ataque).
- Mientras el escudo está ensanchado gira más despacio → se pierde movilidad.

**Derrota:** la cápsula tiene 3 puntos de integridad. Cada fragmento que la toca quita 1. Con 0, termina la partida.

**Victoria:** resistir hasta el final de la tormenta (unos 3 o 4 minutos) y superar el **evento final**: el *núcleo de tormenta*, un fragmento enorme que se parte en varias fases.

**Mejoras durante la partida:** cada 45 segundos aproximadamente, el juego se pausa y ofrece **3 de estas 4** opciones (las del documento, con su contrapartida):

| Mejora | Ventaja | Coste |
|---|---|---|
| Inversión de órbita | La cápsula invierte su sentido de giro cuando quieres | Gasta energía |
| Campo magnético | Atrae los fragmentos ligeros hacia el escudo | El escudo gira un 15 % más lento |
| Señuelo | Una baliza atrae fragmentos durante 5 s | Tiene un tiempo de recarga largo |
| Reparación | Recupera 1 punto de integridad | La cápsula se mueve más despacio durante el resto de la partida |

**Resultados:** tiempo resistido, fragmentos bloqueados, mejoras elegidas y causa de la derrota ("te golpeó un fragmento en espiral por la izquierda").

