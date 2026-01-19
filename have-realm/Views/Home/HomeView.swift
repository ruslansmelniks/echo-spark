import SwiftUI
import Charts

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var showNewMemo = false
    
    var recentMemos: [Memo] {
        Array(appState.memos.prefix(3))
    }
    
    var categoryStats: [CategoryStat] {
        let stats = Dictionary(grouping: appState.memos) { $0.category }
            .map { CategoryStat(category: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
        return stats
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    heroSection
                    statsSection
                    chartSection
                    recentMemosSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .background(Color("BackgroundColor").ignoresSafeArea())
            .navigationTitle("Memo Muse")
            .toolbar { toolbarContent }
            .sheet(isPresented: $showNewMemo) {
                NewMemoView()
            }
        }
    }
    
    private var heroSection: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Good \(greetingTime)")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("You have \(appState.memos.count) memos")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            .padding(20)
            .background(gradientBackground)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
    }
    
    private var statsSection: some View {
        HStack(spacing: 16) {
            statCard(title: "Total", value: "\(appState.memos.count)", icon: "note.text")
            statCard(title: "Favorites", value: "\(appState.memos.filter { $0.isFavorite }.count)", icon: "star.fill")
            statCard(title: "This Week", value: "\(memosThisWeek)", icon: "calendar")
        }
    }
    
    private func statCard(title: String, value: String, icon: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(Color("AccentColor"))
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    private var chartSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Categories")
                .font(.headline)
            
            if categoryStats.isEmpty {
                emptyChartState
            } else {
                Chart(categoryStats) { stat in
                    BarMark(
                        x: .value("Count", stat.count),
                        y: .value("Category", stat.category.rawValue)
                    )
                    .foregroundStyle(Color("AccentColor"))
                    .cornerRadius(6)
                }
                .frame(height: 200)
                .chartXAxis {
                    AxisMarks(position: .bottom)
                }
            }
        }
        .padding(20)
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    private var recentMemosSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Recent Memos")
                    .font(.headline)
                Spacer()
                if !appState.memos.isEmpty {
                    NavigationLink("See All") {
                        MemosListView()
                    }
                    .font(.subheadline)
                }
            }
            
            if recentMemos.isEmpty {
                emptyState
            } else {
                ForEach(recentMemos) { memo in
                    MemoCardView(memo: memo)
                }
            }
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "note.text.badge.plus")
                .font(.system(size: 60))
                .foregroundStyle(Color("AccentColor").opacity(0.3))
            Text("No memos yet")
                .font(.title3)
                .fontWeight(.medium)
            Text("Tap + to create your first memo")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
    
    private var emptyChartState: some View {
        VStack(spacing: 12) {
            Image(systemName: "chart.bar")
                .font(.system(size: 40))
                .foregroundStyle(.secondary.opacity(0.5))
            Text("No data yet")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 200)
    }
    
    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .primaryAction) {
            Button {
                showNewMemo = true
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
            }
        }
    }
    
    private var gradientBackground: some ShapeStyle {
        LinearGradient(
            colors: [Color("AccentColor").opacity(0.15), Color("AccentColor").opacity(0.05)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    private var greetingTime: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12: return "Morning"
        case 12..<17: return "Afternoon"
        default: return "Evening"
        }
    }
    
    private var memosThisWeek: Int {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return appState.memos.filter { $0.createdAt > weekAgo }.count
    }
}

struct CategoryStat: Identifiable {
    let id = UUID()
    let category: Memo.Category
    let count: Int
}
