//
//  SkillCell.swift
//  compositional-layout
//
//  Created by noureddine on 19/9/2025.
//

import UIKit

class SkillCell: UICollectionViewCell {
    @IBOutlet weak var skillNameLabel: UILabel!
    @IBOutlet weak var skillLevelLabel: UILabel!
    @IBOutlet weak var categoryLabel: UILabel!
    @IBOutlet weak var progressView: UIProgressView!
    
    func configure(with skill: Skill) {
        skillNameLabel.text = skill.name
        skillLevelLabel.text = skill.level
        categoryLabel.text = skill.category
        
        let progress: Float = {
            switch skill.level.lowercased() {
            case "expert": return 1.0
            case "advanced": return 0.8
            case "intermediate": return 0.6
            case "beginner": return 0.4
            default: return 0.5
            }
        }()
        
        progressView.progress = progress
        progressView.tintColor = .systemBlue
    }
}
