//
//  ProjectCell.swift
//  compositional-layout
//
//  Created by noureddine on 19/9/2025.
//

import UIKit

class ProjectCell: UICollectionViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var technologiesLabel: UILabel!
    @IBOutlet weak var projectImageView: UIImageView!
    
    func configure(with project: Project) {
        titleLabel.text = project.title
        descriptionLabel.text = project.description
        technologiesLabel.text = project.technologies.joined(separator: " • ")
        
        projectImageView.layer.cornerRadius = 12
        projectImageView.backgroundColor = .systemGray4
    }
}
