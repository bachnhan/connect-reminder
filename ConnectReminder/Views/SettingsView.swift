import SwiftUI

struct SettingsView: View {
    @Environment(AppState.self) private var state
    @State private var showingResetAlert = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.05, green: 0.05, blue: 0.1).ignoresSafeArea()
                
                VStack(spacing: 24) {
                    // Title Header
                    Text("Configuration & Interaction")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 24)
                        .padding(.top, 24)
                    
                    // Danger Zone Card
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Danger Zone")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundColor(.red)
                        
                        Text("Wipe all contact configuration and connection history to start over.")
                            .font(.system(size: 12, design: .rounded))
                            .foregroundColor(.gray)
                        
                        Button(role: .destructive, action: {
                            SoundEffect.click.play()
                            showingResetAlert = true
                        }) {
                            Text("Reset Journey ⚠️")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.red.opacity(0.2))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.red.opacity(0.4), lineWidth: 1)
                                )
                        }
                    }
                    .padding(20)
                    .background(Color.white.opacity(0.02))
                    .cornerRadius(25)
                    .overlay(
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(Color.red.opacity(0.1), lineWidth: 1)
                    )
                    .padding(.horizontal, 24)
                    
                    Spacer()
                }
            }
            .navigationTitle("Settings")
            .alert("Reset application?", isPresented: $showingResetAlert) {
                Button("Confirm Delete All", role: .destructive) {
                    SoundEffect.success.play()
                    state.resetApp()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("All your data will be permanently deleted and cannot be undone.")
            }
        }
    }
}

#Preview {
    SettingsView()
        .environment(AppState())
}
