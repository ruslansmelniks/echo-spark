import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary.opacity(0.5))
                Text("Profile")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.top, 8)
                Text("Coming soon")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .navigationTitle("Profile")
        }
    }
}
