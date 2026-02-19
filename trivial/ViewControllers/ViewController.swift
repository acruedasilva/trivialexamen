//
//  ViewController.swift
//  trivial
//
//  Created by Tardes on 19/2/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var quesitoView: UIView!
    @IBOutlet weak var geografiaView: UIView!
    @IBOutlet weak var arteView: UIView!
    @IBOutlet weak var cienciaView: UIView!
    @IBOutlet weak var historiaView: UIView!
    @IBOutlet weak var entretenimientoView: UIView!
    @IBOutlet weak var deportesView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        quesitoView.layer.cornerRadius = quesitoView.frame.size.width / 2
        quesitoView.layer.masksToBounds = true
    }

    @IBAction func onSelectQuestion(_ sender: Any) {
        TrivialViewModel.shared.selectCategory()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        actualizarQuesitos()
        checkFinish()
    }
    
    private func actualizarQuesitos() {
        let listaQuesitos: [Categoria: UIView] = [
                .Geografía: geografiaView,
                .Arte: arteView,
                .Ciencia: cienciaView,
                .Historia: historiaView,
                .Entretenimiento: entretenimientoView,
                .Deportes: deportesView
            ]
        
        Categoria.allCases.forEach { categoria in
            if let quesito = listaQuesitos[categoria] {
                let conseguido = TrivialViewModel.shared.tieneQuesito(categoria: categoria)

                quesito.alpha = conseguido ? 1.0 : 0.15

                quesito.layer.borderWidth = conseguido ? 0 : 1
                quesito.layer.borderColor = UIColor.lightGray.cgColor
            }
        }
    }
    
    private func checkFinish() {
        if TrivialViewModel.shared.partidaGanada() {
            performSegue(withIdentifier: "Victoria", sender: self)
        }
    }
    
}

