import Foundation

struct Memo: Identifiable, Codable {
    let id: UUID
    var title: String
    var content: String
    var category: Category
    var createdAt: Date
    var isFavorite: Bool
    
    enum Category: String, Codable, CaseIterable {
        case personal = "Personal"
        case work = "Work"
        case ideas = "Ideas"
        case inspiration = "Inspiration"
        
        var emoji: String {
            switch self {
            case .personal: return "👤"
            case .work: return "💼"
            case .ideas: return "💡"
            case .inspiration: return "✨"
            }
        }
    }
    
    static let sampleData: [Memo] = [
        Memo(id: UUID(), title: "Morning Reflections", content: "Today I'm grateful for the beautiful sunrise and a fresh start. Taking time to appreciate the small moments.", category: .personal, createdAt: Date().addingTimeInterval(-86400), isFavorite: true),
        Memo(id: UUID(), title: "Project Ideas", content: "New app concept: A minimalist habit tracker with focus on streaks and visual progress. Clean design, no clutter.", category: .ideas, createdAt: Date().addingTimeInterval(-172800), isFavorite: false),
        Memo(id: UUID(), title: "Team Meeting Notes", content: "Q2 goals: Increase user engagement by 30%, launch 2 new features, improve onboarding flow. Follow up with design team.", category: .work, createdAt: Date().addingTimeInterval(-259200), isFavorite: true),
        Memo(id: UUID(), title: "Design Inspiration", content: "Love the color palette from that art gallery - soft pastels with bold accents. Consider for next project.", category: .inspiration, createdAt: Date().addingTimeInterval(-345600), isFavorite: false),
        Memo(id: UUID(), title: "Weekend Goals", content: "Finish reading that book, go for a hike, cook something new. Less screen time, more present moments.", category: .personal, createdAt: Date().addingTimeInterval(-432000), isFavorite: false),
    ]
}
