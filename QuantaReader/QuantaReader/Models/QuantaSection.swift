import Foundation

enum QuantaSection: String, CaseIterable, Identifiable {
    case home = "Home"
    case mathematics = "Mathematics"
    case physics = "Physics"
    case biology = "Biology"
    case computerScience = "Computer Science"

    var id: String {
        rawValue
    }

    var shortTitle: String {
        switch self {
        case .home:
            return "Home"
        case .mathematics:
            return "Math"
        case .physics:
            return "Physics"
        case .biology:
            return "Biology"
        case .computerScience:
            return "CS"
        }
    }

    var categoryID: Int? {
        switch self {
        case .home:
            return nil
        case .mathematics:
            return 188
        case .physics:
            return 189
        case .biology:
            return 191
        case .computerScience:
            return 190
        }
    }
    
    static var searchableSections: [QuantaSection] {
        [.mathematics, .physics, .biology, .computerScience]
    }
    
    static func sections(fromCategoryIDs categoryIDs: [Int]) -> [QuantaSection] {
        var sections: [QuantaSection] = []

        if categoryIDs.contains(188) {
            sections.append(.mathematics)
        }

        if categoryIDs.contains(189) {
            sections.append(.physics)
        }

        if categoryIDs.contains(190) {
            sections.append(.computerScience)
        }

        if categoryIDs.contains(191) {
            sections.append(.biology)
        }

        return sections
    }
    
}
