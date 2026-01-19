import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentPage = 0
    
    let pages = [
        OnboardingPage(
            icon: "note.text",
            title: "Capture Your Thoughts",
            description: "Quick and beautiful notes for all your ideas, reflections, and memories"
        ),
        OnboardingPage(
            icon: "folder",
            title: "Stay Organized",
            description: "Categorize your memos to find what you need, when you need it"
        ),
        OnboardingPage(
            icon: "star.fill",
            title: "Mark Favorites",
            description: "Keep your most important memos close with favorites"
        )
    ]
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            TabView(selection: $currentPage) {
                ForEach(0..<pages.count, id: \.self) { index in
                    pageView(pages[index])
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            
            Button {
                if currentPage < pages.count - 1 {
                    withAnimation {
                        currentPage += 1
                    }
                } else {
                    appState.hasCompletedOnboarding = true
                }
            } label: {
                Text(currentPage < pages.count - 1 ? "Continue" : "Get Started")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color("AccentColor"))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
        }
        .background(Color("BackgroundColor").ignoresSafeArea())
    }
    
    private func pageView(_ page: OnboardingPage) -> some View {
        VStack(spacing: 24) {
            Image(systemName: page.icon)
                .font(.system(size: 80))
                .foregroundStyle(Color("AccentColor"))
                .symbolEffect(.bounce, value: currentPage)
            
            Text(page.title)
                .font(.title)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            
            Text(page.description)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
        }
        .padding(.vertical, 40)
    }
}

struct OnboardingPage {
    let icon: String
    let title: String
    let description: String
}
