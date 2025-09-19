//
//  ProfileHeaderCellCollectionViewCell.swift
//  compositional-layout
//
//  Created by noureddine on 19/9/2025.
//

import UIKit

class ProfileHeaderCell: UICollectionViewCell {
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var summaryLabel: UILabel!
    @IBOutlet weak var profileImageView: UIImageView!
    
    func configure(with profile: ProfileHeader) {
        nameLabel.text = profile.name
        //titleLabel.text = profile.title
        //locationLabel.text = profile.location
        //summaryLabel.text = profile.summary
        
        profileImageView.layer.cornerRadius = 16
        profileImageView.backgroundColor = .systemBlue
    }
}
