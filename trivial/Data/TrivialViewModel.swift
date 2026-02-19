//
//  TrivialViewModel.swift
//  trivial
//
//  Created by Tardes on 19/2/26.
//

import Foundation

final class TrivialViewModel {
    
    static let shared = TrivialViewModel()
    
    var preguntas: [String: [Pregunta]] = bancoDePreguntas
    var categoriaSeleccionada: Categoria?
    var preguntaSeleccionada: Pregunta?
    var respuestas: [String] = []
    var quesitos: Set<Categoria> = []
    
    private init() {
    }
    
    func selectPregunta(categoria: Categoria){
        preguntaSeleccionada = preguntas[categoria.rawValue]?.randomElement()
    }
    
    func selectCategory() {
        categoriaSeleccionada = Categoria.allCases.randomElement()
    }
    
    func saveQuesito() {
        quesitos.insert(categoriaSeleccionada!)
    }
    
    func verificarRespuesta(respuesta: Int) -> Bool {
        respuesta == preguntaSeleccionada!.respuestaCorrecta
    }
    
    func partidaGanada() -> Bool {
        quesitos.count == Categoria.allCases.count
    }
    
    func tieneQuesito(categoria: Categoria) ->Bool {
        quesitos.contains(categoria)
    }
    
    func reiniciarJuego() {
        quesitos.removeAll()
    }
}
