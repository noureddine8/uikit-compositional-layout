//
//  ExperienceCell.swift
//  compositional-layout
//
//  Created by noureddine on 19/9/2025.
//

import UIKit

class ExperienceCell: UICollectionViewCell {
    @IBOutlet weak var companyLabel: UILabel!
    @IBOutlet weak var positionLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var logoImageView: UIImageView!
    
    func configure(with experience: Experience) {
        companyLabel.text = experience.company
        positionLabel.text = experience.position
        durationLabel.text = experience.duration
        descriptionLabel.text = experience.description
        
        logoImageView.layer.cornerRadius = 8
        logoImageView.backgroundColor = .systemGray5
    }
}
