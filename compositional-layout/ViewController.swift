//
//  ViewController.swift
//  compositional-layout
//
//  Created by noureddine on 19/9/2025.
//

import UIKit


class ViewController: UIViewController {
    @IBOutlet weak var collectionView: UICollectionView!
        
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
    }
    
    private func setupCollectionView() {
        collectionView.collectionViewLayout = createCompositionalLayout()
        collectionView.delegate = self
        collectionView.dataSource = self
        
        // Register cells and supplementary views
        collectionView.register(UINib(nibName: "ProfileHeaderCell", bundle: nil), forCellWithReuseIdentifier: "ProfileHeaderCell")
        collectionView.register(UINib(nibName: "ExperienceCell", bundle: nil), forCellWithReuseIdentifier: "ExperienceCell")
        collectionView.register(UINib(nibName: "SkillCell", bundle: nil), forCellWithReuseIdentifier: "SkillCell")
        collectionView.register(UINib(nibName: "ProjectCell", bundle: nil), forCellWithReuseIdentifier: "ProjectCell")
        collectionView.register(UINib(nibName: "AchievementCell", bundle: nil), forCellWithReuseIdentifier: "AchievementCell")
        collectionView.register(UINib(nibName: "SectionHeaderView", bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "SectionHeaderView")
    }
    
    private func createCompositionalLayout() -> UICollectionViewCompositionalLayout {
        return UICollectionViewCompositionalLayout { sectionIndex, environment in
            guard let sectionType = SectionType(rawValue: sectionIndex) else {
                return self.createDefaultSection()
            }
            
            switch sectionType {
            case .profile:
                return self.createProfileSection()
            case .experience:
                return self.createExperienceSection()
            case .skills:
                return self.createSkillsSection()
            case .projects:
                return self.createProjectsSection()
            case .achievements:
                return self.createAchievementsSection()
            }
        }
    }
    
    private func createProfileSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(200)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(200)
        )
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = NSDirectionalEdgeInsets(top: 20, leading: 16, bottom: 20, trailing: 16)
        
        return section
    }
    
    private func createExperienceSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(150)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(150)
        )
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 16, bottom: 20, trailing: 16)
        
        let headerSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(50)
        )
        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )
        section.boundarySupplementaryItems = [header]
        
        return section
    }
    
    private func createSkillsSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(0.5),
            heightDimension: .absolute(80)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 4, bottom: 4, trailing: 4)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(80)
        )
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 16, bottom: 20, trailing: 16)
        
        let headerSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(50)
        )
        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )
        section.boundarySupplementaryItems = [header]
        
        return section
    }
    
    private func createProjectsSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(280)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(0.85),
            heightDimension: .absolute(280)
        )
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .groupPaging
        section.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 8, bottom: 20, trailing: 8)
        
        let headerSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(50)
        )
        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )
        section.boundarySupplementaryItems = [header]
        
        return section
    }
    
    private func createAchievementsSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(120)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = NSDirectionalEdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(120)
        )
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 16, bottom: 40, trailing: 16)
        
        let headerSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(50)
        )
        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )
        section.boundarySupplementaryItems = [header]
        
        return section
    }
    
    private func createDefaultSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(100)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(100)
        )
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        return NSCollectionLayoutSection(group: group)
    }
}

// MARK: - Collection View Data Source & Delegate
extension ViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return SectionType.allCases.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard let sectionType = SectionType(rawValue: section) else { return 0 }
        
        switch sectionType {
        case .profile: return 1
        case .experience: return experiences.count
        case .skills: return skills.count
        case .projects: return projects.count
        case .achievements: return achievements.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let sectionType = SectionType(rawValue: indexPath.section) else {
            return UICollectionViewCell()
        }
        
        switch sectionType {
        case .profile:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProfileHeaderCell", for: indexPath) as! ProfileHeaderCell
            cell.configure(with: profileData)
            return cell
            
        case .experience:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ExperienceCell", for: indexPath) as! ExperienceCell
            cell.configure(with: experiences[indexPath.item])
            return cell
            
        case .skills:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SkillCell", for: indexPath) as! SkillCell
            cell.configure(with: skills[indexPath.item])
            return cell
            
        case .projects:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProjectCell", for: indexPath) as! ProjectCell
            cell.configure(with: projects[indexPath.item])
            return cell
            
        case .achievements:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AchievementCell", for: indexPath) as! AchievementCell
            cell.configure(with: achievements[indexPath.item])
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        if kind == UICollectionView.elementKindSectionHeader {
            let header = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: "SectionHeaderView", for: indexPath) as! SectionHeaderView
            
            if let sectionType = SectionType(rawValue: indexPath.section) {
                header.configure(with: sectionType.title)
            }
            
            return header
        }
        
        return UICollectionReusableView()
    }
}

let profileData = ProfileHeader(
    name: "Sarah Chen",
    title: "Senior iOS Developer & Technical Lead",
    location: "San Francisco, CA",
    summary: "Passionate iOS developer with 6+ years of experience building scalable mobile applications. Led development teams and shipped products used by millions of users globally."
)

let experiences = [
    Experience(
        company: "TechFlow Inc.",
        position: "Senior iOS Developer",
        duration: "2022 - Present",
        description: "Leading iOS development for fintech app with 2M+ users. Implemented advanced security features and improved app performance by 40%.",
        logo: "techflow"
    ),
    Experience(
        company: "InnovateLab",
        position: "iOS Developer",
        duration: "2020 - 2022",
        description: "Developed healthcare mobile applications using Swift and SwiftUI. Collaborated with cross-functional teams to deliver HIPAA-compliant solutions.",
        logo: "innovatelab"
    ),
    Experience(
        company: "StartupXYZ",
        position: "Junior iOS Developer",
        duration: "2019 - 2020",
        description: "Built consumer-facing iOS apps from scratch. Gained expertise in Core Data, networking, and third-party integrations.",
        logo: "startupxyz"
    )
]

let skills = [
    Skill(name: "Swift", level: "Expert", category: "Programming"),
    Skill(name: "SwiftUI", level: "Advanced", category: "UI Framework"),
    Skill(name: "UIKit", level: "Expert", category: "UI Framework"),
    Skill(name: "Core Data", level: "Advanced", category: "Database"),
    Skill(name: "REST APIs", level: "Expert", category: "Networking"),
    Skill(name: "Git", level: "Advanced", category: "Version Control"),
    Skill(name: "Xcode", level: "Expert", category: "Tools"),
    Skill(name: "Architecture Patterns", level: "Advanced", category: "Design")
]

let projects = [
    Project(
        title: "FinanceTracker Pro",
        description: "Personal finance management app with real-time analytics, budget tracking, and investment portfolio management.",
        technologies: ["SwiftUI", "Core Data", "Charts", "CloudKit"],
        imageUrl: "finance_app"
    ),
    Project(
        title: "HealthSync",
        description: "Healthcare platform connecting patients with providers through secure messaging and appointment scheduling.",
        technologies: ["UIKit", "Firebase", "HealthKit", "Push Notifications"],
        imageUrl: "health_app"
    ),
    Project(
        title: "EcoTravel",
        description: "Sustainable travel planning app with carbon footprint tracking and eco-friendly destination recommendations.",
        technologies: ["Swift", "MapKit", "Core Location", "REST APIs"],
        imageUrl: "travel_app"
    )
]

let achievements = [
    Achievement(
        title: "iOS App Excellence Award",
        organization: "Apple Developer Conference",
        date: "2023",
        description: "Recognized for outstanding user interface design and innovative use of iOS technologies."
    ),
    Achievement(
        title: "Top Performer Award",
        organization: "TechFlow Inc.",
        date: "2023",
        description: "Achieved highest performance rating for technical excellence and team leadership."
    ),
    Achievement(
        title: "Certified iOS Developer",
        organization: "Apple Developer Academy",
        date: "2022",
        description: "Completed advanced iOS development certification with focus on SwiftUI and modern architectures."
    ),
    Achievement(
        title: "Hackathon Winner",
        organization: "Silicon Valley Mobile Hackathon",
        date: "2021",
        description: "First place for developing innovative AR-based shopping experience in 48 hours."
    )
]
