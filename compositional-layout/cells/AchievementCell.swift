//
//  AchievementCell.swift
//  compositional-layout
//
//  Created by noureddine on 19/9/2025.
//

import UIKit

class AchievementCell: UICollectionViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var organizationLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var iconImageView: UIImageView!
    
    func configure(with achievement: Achievement) {
        titleLabel.text = achievement.title
        organizationLabel.text = achievement.organization
        dateLabel.text = achievement.date
        descriptionLabel.text = achievement.description
        
        iconImageView.layer.cornerRadius = 20
        iconImageView.backgroundColor = .systemOrange
    }
}
