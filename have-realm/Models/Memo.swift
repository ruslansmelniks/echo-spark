import Foundation

struct Memo: Identifiable, Codable {
    let id: UUID
    var userId: UUID?
    var title: String
    var transcript: String
    var summary: String?
    var audioUrl: String?
    var duration: Int
    var categories: [String]
    var tasks: [String]
    var folderId: UUID?
    var language: String?
    var visibility: String
    var transcriptionStatus: String
    var authorName: String
    var likes: Int
    var viewCount: Int
    var isPublic: Bool
    var createdAt: Date
    var updatedAt: Date
    
    enum CodingKeys: String, CodingKey {
        case id, title, transcript, summary, duration, categories, tasks, language, visibility, likes
        case userId = "user_id"
        case audioUrl = "audio_url"
        case folderId = "folder_id"
        case transcriptionStatus = "transcription_status"
        case authorName = "author_name"
        case viewCount = "view_count"
        case isPublic = "is_public"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
