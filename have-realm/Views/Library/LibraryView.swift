import SwiftUI

struct LibraryView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab = "all"
    @State private var showFolderSidebar = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.warmBackground
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    statsSection
                    
                    tabSelector
                    
                    if appState.memos.isEmpty {
                        emptyState
                    } else {
                        memosList
                    }
                }
            }
            .navigationTitle("My Library")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private var statsSection: some View {
        HStack(spacing: 16) {
            statCard(value: "\(appState.memos.count)", label: "memos")
            statCard(value: totalDuration, label: "total")
            statCard(value: "0", label: "folders")
        }
        .padding()
    }
    
    private func statCard(value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 24, weight: .semibold, design: .serif))
                .foregroundColor(.warmForeground)
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.warmForeground.opacity(0.6))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.04), radius: 4, y: 2)
    }
    
    private var totalDuration: String {
        let total = appState.memos.reduce(0) { $0 + $1.duration }
        let minutes = total / 60
        return "\(minutes)min"
    }
    
    private var tabSelector: some View {
        HStack(spacing: 0) {
            tabButton(title: "All Memos", id: "all")
            tabButton(title: "Saved", id: "saved")
        }
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
    
    private func tabButton(title: String, id: String) -> some View {
        Button {
            selectedTab = id
        } label: {
            Text(title)
                .font(.system(size: 16, weight: selectedTab == id ? .semibold : .regular))
                .foregroundColor(selectedTab == id ? .warmForeground : .warmForeground.opacity(0.5))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    selectedTab == id ?
                    Color.white :
                    Color.clear
                )
                .cornerRadius(12)
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "mic.fill")
                .font(.system(size: 60))
                .foregroundColor(.coral.opacity(0.3))
            
            Text("No memos yet")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.warmForeground)
            
            Text("Tap the Record tab to create your first memo")
                .font(.system(size: 14))
                .foregroundColor(.warmForeground.opacity(0.6))
                .multilineTextAlignment(.center)
        }
        .frame(maxHeight: .infinity)
        .padding()
    }
    
    private var memosList: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(filteredMemos) { memo in
                    MemoCardView(memo: memo)
                }
            }
            .padding()
        }
    }
    
    private var filteredMemos: [Memo] {
        // TODO: Filter by saved/bookmarked when implemented
        appState.memos
    }
}

#Preview {
    LibraryView()
        .environmentObject(AppState())
}

struct MemoCardView: View {
    let memo: Memo
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.warmForeground.opacity(0.3))
                
                Text(memo.authorName)
                    .font(.system(size: 14))
                    .foregroundColor(.warmForeground.opacity(0.6))
                
                Spacer()
            }
            
            Text(memo.title)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.warmForeground)
            
            if let summary = memo.summary {
                Text(summary)
                    .font(.system(size: 14))
                    .foregroundColor(.warmForeground.opacity(0.7))
                    .lineLimit(2)
            }
            
            if !memo.categories.isEmpty {
                categoryTags
            }
            
            if let audioUrl = memo.audioUrl {
                audioPlayer
            }
            
            if !memo.tasks.isEmpty {
                tasksList
            }
            
            Text(memo.createdAt.formatted(date: .abbreviated, time: .omitted))
                .font(.system(size: 12))
                .foregroundColor(.warmForeground.opacity(0.5))
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.04), radius: 4, y: 2)
    }
    
    private var categoryTags: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(memo.categories, id: \.self) { category in
                    Text(category)
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.categoryColor(category))
                        .cornerRadius(12)
                }
            }
        }
    }
    
    private var audioPlayer: some View {
        HStack {
            Button {
                // TODO: Play audio
            } label: {
                Image(systemName: "play.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.coral500)
            }
            
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.warmMuted)
                .frame(height: 4)
            
            Text(durationString)
                .font(.system(size: 12))
                .foregroundColor(.warmForeground.opacity(0.6))
        }
    }
    
    private var durationString: String {
        let minutes = memo.duration / 60
        let seconds = memo.duration % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    private var tasksList: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(Array(memo.tasks.prefix(3)), id: \.self) { task in
                HStack(spacing: 8) {
                    Image(systemName: "square")
                        .font(.system(size: 14))
                        .foregroundColor(.warmForeground.opacity(0.4))
                    
                    Text(task)
                        .font(.system(size: 14))
                        .foregroundColor(.warmForeground)
                }
            }
        }
    }
}
