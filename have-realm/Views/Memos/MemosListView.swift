import SwiftUI

struct MemosListView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                Image(systemName: "note.text")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary.opacity(0.5))
                Text("Memos List")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.top, 8)
                Text("Coming soon")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .navigationTitle("All Memos")
        }
    }
}
