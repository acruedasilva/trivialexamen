//
//  ResultadoViewController.swift
//  trivial
//
//  Created by Tardes on 19/2/26.
//

import UIKit

class ResultadoViewController: UIViewController {

    @IBOutlet weak var confettiImageView: UIImageView!
    @IBOutlet weak var restartButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        confettiImageView.image = UIImage.gif(name: "confeti")
        confettiImageView.contentMode = .scaleAspectFill
    }
    

    @IBAction func restartGame(_ sender: Any) {
        TrivialViewModel.shared.reiniciarJuego()
        navigationController?.popToRootViewController(animated: true)
    }
    

}
