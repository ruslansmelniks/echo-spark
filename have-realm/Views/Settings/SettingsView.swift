import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedLanguage = "auto"
    @State private var showLanguagePicker = false
    
    let languages = [
        "auto": "Auto-detect",
        "en": "English",
        "ru": "Russian",
        "uk": "Ukrainian",
        "es": "Spanish",
        "fr": "French",
        "de": "German",
        "lv": "Latvian"
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.warmBackground
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        profileCard
                        
                        languageSection
                        
                        accountSection
                        
                        recordingSection
                        
                        supportSection
                        
                        signOutButton
                    }
                    .padding()
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private var profileCard: some View {
        HStack(spacing: 16) {
            Circle()
                .fill(Color.coral.opacity(0.2))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: "person.fill")
                        .font(.system(size: 28))
                        .foregroundColor(.coral500)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(appState.currentUser?.displayName ?? "Guest User")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.warmForeground)
                
                Text(appState.currentUser?.email ?? "Not signed in")
                    .font(.system(size: 14))
                    .foregroundColor(.warmForeground.opacity(0.6))
            }
            
            Spacer()
            
            Button {
                // TODO: Edit profile
            } label: {
                Text("Edit")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.coral500)
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.04), radius: 4, y: 2)
    }
    
    private var languageSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recording Language")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.warmForeground.opacity(0.6))
                .padding(.horizontal, 4)
            
            Button {
                showLanguagePicker.toggle()
            } label: {
                HStack {
                    Text(languages[selectedLanguage] ?? "Auto-detect")
                        .font(.system(size: 16))
                        .foregroundColor(.warmForeground)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.down")
                        .font(.system(size: 14))
                        .foregroundColor(.warmForeground.opacity(0.4))
                }
                .padding(16)
                .background(Color.white)
                .cornerRadius(12)
            }
        }
        .confirmationDialog("Select Language", isPresented: $showLanguagePicker) {
            ForEach(languages.sorted(by: { $0.key < $1.key }), id: \.key) { key, value in
                Button(value) {
                    selectedLanguage = key
                    appState.selectedLanguage = key
                }
            }
        }
    }
    
    private var accountSection: some View {
        sectionGroup(title: "Account") {
            settingsRow(icon: "person.circle", title: "Edit Profile")
            settingsRow(icon: "creditcard", title: "Manage Subscription")
        }
    }
    
    private var recordingSection: some View {
        sectionGroup(title: "Recording") {
            settingsRow(icon: "waveform", title: "Audio Quality")
            settingsRow(icon: "square.and.arrow.down", title: "Auto-save")
        }
    }
    
    private var supportSection: some View {
        sectionGroup(title: "Support") {
            settingsRow(icon: "questionmark.circle", title: "Help Center")
            settingsRow(icon: "lock.shield", title: "Privacy Policy")
            settingsRow(icon: "doc.text", title: "Terms of Service")
        }
    }
    
    private func sectionGroup<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.warmForeground.opacity(0.6))
                .padding(.horizontal, 4)
            
            VStack(spacing: 0) {
                content()
            }
            .background(Color.white)
            .cornerRadius(12)
        }
    }
    
    private func settingsRow(icon: String, title: String) -> some View {
        Button {
            // TODO: Navigate to detail
        } label: {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(.coral500)
                    .frame(width: 24)
                
                Text(title)
                    .font(.system(size: 16))
                    .foregroundColor(.warmForeground)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.warmForeground.opacity(0.3))
            }
            .padding(16)
        }
    }
    
    private var signOutButton: some View {
        Button {
            // TODO: Sign out
        } label: {
            Text("Sign Out")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.red)
                .cornerRadius(12)
        }
        .padding(.top, 20)
    }
}

#Preview {
    SettingsView()
        .environmentObject(AppState())
}
