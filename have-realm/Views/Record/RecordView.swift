import SwiftUI

struct RecordView: View {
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
                
                VStack(spacing: 24) {
                    languageSelector
                    
                    Spacer()
                    
                    recordingArea
                    
                    Spacer()
                    
                    topicSuggestions
                }
                .padding()
            }
            .navigationTitle("Record")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private var languageSelector: some View {
        Button {
            showLanguagePicker.toggle()
        } label: {
            HStack {
                Text(languages[selectedLanguage] ?? "Auto-detect")
                    .font(.system(size: 16))
                Image(systemName: "chevron.down")
                    .font(.system(size: 12))
            }
            .foregroundColor(.warmForeground)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.white)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.04), radius: 4, y: 2)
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
    
    private var recordingArea: some View {
        VStack(spacing: 32) {
            waveform
            
            Text(timeString)
                .font(.system(size: 48, design: .serif))
                .foregroundColor(.warmForeground)
            
            recordButton
            
            if appState.isRecording {
                controlButtons
            }
        }
        .padding(.vertical, 40)
    }
    
    private var waveform: some View {
        HStack(spacing: 4) {
            ForEach(0..<12, id: \.self) { index in
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.coral500)
                    .frame(width: 4, height: waveHeight(for: index))
                    .animation(
                        .easeInOut(duration: 0.3)
                        .repeatForever(autoreverses: true)
                        .delay(Double(index) * 0.1),
                        value: appState.isRecording
                    )
            }
        }
        .frame(height: 60)
    }
    
    private func waveHeight(for index: Int) -> CGFloat {
        if !appState.isRecording { return 20 }
        let baseHeights: [CGFloat] = [20, 35, 50, 45, 30, 55, 40, 48, 35, 42, 38, 25]
        return baseHeights[index]
    }
    
    private var timeString: String {
        let minutes = Int(appState.recordingDuration) / 60
        let seconds = Int(appState.recordingDuration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    private var recordButton: some View {
        Button {
            if appState.isRecording {
                stopRecording()
            } else {
                startRecording()
            }
        } label: {
            Circle()
                .fill(Color.coral)
                .frame(width: 80, height: 80)
                .overlay(
                    Image(systemName: appState.isRecording ? "stop.fill" : "mic.fill")
                        .font(.system(size: 32))
                        .foregroundColor(.white)
                )
                .shadow(color: Color.coral.opacity(appState.isRecording ? 0.4 : 0.2),
                       radius: appState.isRecording ? 20 : 10)
        }
    }
    
    private var controlButtons: some View {
        HStack(spacing: 20) {
            Button {
                pauseRecording()
            } label: {
                Text("Pause")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.warmForeground)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.white)
                    .cornerRadius(24)
            }
            
            Button {
                stopRecording()
            } label: {
                Text("Stop")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.coral500)
                    .cornerRadius(24)
            }
        }
    }
    
    private var topicSuggestions: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Topic suggestions")
                .font(.system(size: 14))
                .foregroundColor(.warmForeground.opacity(0.6))
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(["Ideas", "Reflections", "Tasks", "Questions", "Nuggets"], id: \.self) { topic in
                        Text(topic)
                            .font(.system(size: 14))
                            .foregroundColor(.warmForeground)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.white)
                            .cornerRadius(16)
                    }
                }
            }
        }
    }
    
    private func startRecording() {
        appState.isRecording = true
        appState.recordingDuration = 0
        // TODO: Start actual audio recording
    }
    
    private func pauseRecording() {
        // TODO: Pause recording
    }
    
    private func stopRecording() {
        appState.isRecording = false
        appState.recordingDuration = 0
        // TODO: Stop recording and process
    }
}

#Preview {
    RecordView()
        .environmentObject(AppState())
}
