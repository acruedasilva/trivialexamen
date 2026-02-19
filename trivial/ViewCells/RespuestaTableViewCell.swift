//
//  RespuestaTableViewCell.swift
//  trivial
//
//  Created by Tardes on 19/2/26.
//

import UIKit

class RespuestaTableViewCell: UITableViewCell {

    @IBOutlet weak var respuestaLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    func configure(with respuesta: String) {
        respuestaLabel.text = respuesta
    }
}
