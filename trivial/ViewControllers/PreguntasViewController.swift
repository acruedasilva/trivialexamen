//
//  PreguntasViewController.swift
//  trivial
//
//  Created by Tardes on 19/2/26.
//

import UIKit

class PreguntasViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var preguntaLabel: UILabel!
    @IBOutlet weak var respuestasTableView: UITableView!
    
    private let trivialVM = TrivialViewModel.shared
    var respuestas: [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        respuestasTableView.delegate = self
        respuestasTableView.dataSource = self
        
        if let cat = trivialVM.categoriaSeleccionada {
            trivialVM.selectPregunta(categoria: cat)
            if let pregunta = trivialVM.preguntaSeleccionada {
                preguntaLabel.text = pregunta.enunciado
                respuestas = pregunta.opciones
            }
        }
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        respuestas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Respuesta Cell", for: indexPath) as! RespuestaTableViewCell
        let respuesta = respuestas[indexPath.row]
        cell.configure(with: respuesta)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            let seleccion = indexPath.row
            
        if trivialVM.verificarRespuesta(respuesta: seleccion) {
            trivialVM.saveQuesito()
            showAlert(title: "Resultado", message: "¡Has ganado un quesito!")
        } else {
            showAlert(title: "Fallaste", message: "Sigue jugando")
        }
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
        
            self.navigationController?.popViewController(animated: true)
        }))
        present(alert, animated: true, completion: nil)
    
    }
    
}
