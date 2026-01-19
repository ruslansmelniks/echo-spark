import SwiftUI

struct NewMemoView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var appState: AppState
    @State private var title = ""
    @State private var content = ""
    @State private var selectedCategory: Memo.Category = .personal
    @State private var isFavorite = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Title", text: $title)
                        .font(.headline)
                }
                
                Section {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(Memo.Category.allCases, id: \.self) { category in
                            Text("\(category.emoji) \(category.rawValue)")
                                .tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Toggle("Favorite", isOn: $isFavorite)
                }
                
                Section {
                    TextEditor(text: $content)
                        .frame(minHeight: 200)
                } header: {
                    Text("Content")
                }
            }
            .navigationTitle("New Memo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveMemo()
                    }
                    .disabled(title.isEmpty || content.isEmpty)
                }
            }
        }
    }
    
    private func saveMemo() {
        let newMemo = Memo(
            id: UUID(),
            title: title,
            content: content,
            category: selectedCategory,
            createdAt: Date(),
            isFavorite: isFavorite
        )
        appState.addMemo(newMemo)
        dismiss()
    }
}
