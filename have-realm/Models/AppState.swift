import SwiftUI

class AppState: ObservableObject {
    @Published var memos: [Memo] = Memo.sampleData
    @Published var hasCompletedOnboarding: Bool = false
    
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
