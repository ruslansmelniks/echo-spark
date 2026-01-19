import SwiftUI

class AppState: ObservableObject {
    @Published var memos: [Memo] = []
    @Published var currentUser: User?
    @Published var isAuthenticated = false
    @Published var selectedLanguage: String = "auto"
    @Published var isRecording = false
    @Published var recordingDuration: TimeInterval = 0
    
    func addMemo(_ memo: Memo) {
        memos.insert(memo, at: 0)
    }
    
    func deleteMemo(_ memo: Memo) {
        memos.removeAll { $0.id == memo.id }
    }
    
    func updateMemo(_ memo: Memo) {
        if let index = memos.firstIndex(where: { $0.id == memo.id }) {
            memos[index] = memo
        }
    }
}

struct User: Codable, Identifiable {
    let id: UUID
    var displayName: String?
    var email: String
    var avatarUrl: String?
}
