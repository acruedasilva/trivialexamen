//
//  Preguntas.swift
//  trivial
//
//  Created by Tardes on 19/2/26.
//

import Foundation

struct Pregunta {
    let enunciado: String
    let opciones: [String]
    let respuestaCorrecta: Int
}

enum Categoria: String, CaseIterable {
    case Geografía
    case Arte
    case Historia
    case Ciencia
    case Entretenimiento
    case Deportes
}

let bancoDePreguntas: [String: [Pregunta]] = [
    "Geografía": [
        Pregunta(enunciado: "¿Cuál es el río más largo del mundo?", opciones: ["Amazonas", "Nilo", "Misisipi", "Sena"], respuestaCorrecta: 0),
        Pregunta(enunciado: "¿En qué continente está el desierto del Sahara?", opciones: ["Asia", "América", "África", "Oceanía"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿Cuál es la capital de Japón?", opciones: ["Kioto", "Osaka", "Tokio", "Seúl"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿Qué país tiene forma de bota?", opciones: ["España", "Italia", "Grecia", "Francia"], respuestaCorrecta: 1)
    ],
    "Arte": [
        Pregunta(enunciado: "¿Quién pintó la 'Mona Lisa'?", opciones: ["Van Gogh", "Picasso", "Da Vinci", "Dalí"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿En qué ciudad está el Museo del Prado?", opciones: ["Barcelona", "Sevilla", "Madrid", "Valencia"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿Quién esculpió el 'David'?", opciones: ["Miguel Ángel", "Donatello", "Bernini", "Rodin"], respuestaCorrecta: 0),
        Pregunta(enunciado: "¿A qué estilo pertenece Dalí?", opciones: ["Cubismo", "Impresionismo", "Surrealismo", "Barroco"], respuestaCorrecta: 2)
    ],
    "Ciencia": [
        Pregunta(enunciado: "¿Cuál es el símbolo químico del oro?", opciones: ["Ag", "Fe", "Au", "Pb"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿Qué planeta es el 'Planeta Rojo'?", opciones: ["Venus", "Marte", "Júpiter", "Saturno"], respuestaCorrecta: 1),
        Pregunta(enunciado: "¿Cuál es el órgano más grande del cuerpo?", opciones: ["Hígado", "Corazón", "Piel", "Pulmones"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿Cuántos huesos tiene un adulto?", opciones: ["206", "150", "300", "215"], respuestaCorrecta: 0)
    ],
    "Entretenimiento": [
        Pregunta(enunciado: "¿Cómo se llama el ratón más famoso de Disney?", opciones: ["Jerry", "Mickey", "Stuart", "Speedy"], respuestaCorrecta: 1),
        Pregunta(enunciado: "¿Cuál es la película más taquillera de la historia?", opciones: ["Titanic", "Avatar", "Endgame", "Star Wars"], respuestaCorrecta: 1),
        Pregunta(enunciado: "¿Quién es el Rey del Pop?", opciones: ["Elvis", "Michael Jackson", "Prince", "Bowie"], respuestaCorrecta: 1),
        Pregunta(enunciado: "¿En qué ciudad vive Batman?", opciones: ["Metrópolis", "Central City", "Gotham", "Nueva York"], respuestaCorrecta: 2)
    ],
    "Historia": [
        Pregunta(enunciado: "¿En qué año se descubrió América?", opciones: ["1492", "1500", "1485", "1512"], respuestaCorrecta: 0),
        Pregunta(enunciado: "¿Quién fue el primer presidente de EE.UU.?", opciones: ["Lincoln", "Washington", "Jefferson", "Roosevelt"], respuestaCorrecta: 1),
        Pregunta(enunciado: "¿En qué país nació Napoleón?", opciones: ["España", "Italia", "Francia", "Bélgica"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿Cómo se llamaba la civilización de las pirámides?", opciones: ["Maya", "Inca", "Egipcia", "Romana"], respuestaCorrecta: 2)
    ],
    "Deportes": [
        Pregunta(enunciado: "¿Cuántos jugadores tiene un equipo de fútbol?", opciones: ["10", "12", "11", "9"], respuestaCorrecta: 2),
        Pregunta(enunciado: "¿Cada cuántos años hay Juegos Olímpicos?", opciones: ["2", "4", "5", "6"], respuestaCorrecta: 1),
        Pregunta(enunciado: "¿Quién ha ganado más Balones de Oro?", opciones: ["Cristiano", "Messi", "Pelé", "Zidane"], respuestaCorrecta: 1),
        Pregunta(enunciado: "¿En qué deporte se usa un 'puck'?", opciones: ["Tenis", "Golf", "Hockey hielo", "Béisbol"], respuestaCorrecta: 2)
    ]
]
