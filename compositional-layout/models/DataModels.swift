//
//  DataModels.swift
//  compositional-layout
//
//  Created by noureddine on 19/9/2025.
//


// MARK: - Data Models
struct ProfileHeader {
    let name: String
    let title: String
    let location: String
    let summary: String
}

struct Experience {
    let company: String
    let position: String
    let duration: String
    let description: String
    let logo: String
}

struct Skill {
    let name: String
    let level: String
    let category: String
}

struct Project {
    let title: String
    let description: String
    let technologies: [String]
    let imageUrl: String
}

struct Achievement {
    let title: String
    let organization: String
    let date: String
    let description: String
}

// MARK: - Section Types
enum SectionType: Int, CaseIterable {
    case profile = 0
    case experience = 1
    case skills = 2
    case projects = 3
    case achievements = 4
    
    var title: String {
        switch self {
        case .profile: return ""
        case .experience: return "Experience"
        case .skills: return "Skills & Expertise"
        case .projects: return "Featured Projects"
        case .achievements: return "Achievements"
        }
    }
}
