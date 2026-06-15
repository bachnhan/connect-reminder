import SwiftUI

struct SettingsView: View {
    @Environment(AppState.self) private var state
    @Environment(\.dismiss) private var dismiss
    @State private var showingResetAlert = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.05, green: 0.05, blue: 0.12), Color(red: 0.02, green: 0.02, blue: 0.05)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    VStack(spacing: 20) {
                        // Sound Settings
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Preferences")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                            
                            Toggle(isOn: Binding(
                                get: { !state.isMuted },
                                set: { state.isMuted = !$0; if $0 { SoundEffect.click.play() } }
                            )) {
                                HStack(spacing: 12) {
                                    Image(systemName: !state.isMuted ? "speaker.wave.2.fill" : "speaker.slash.fill")
                                        .foregroundColor(.teal)
                                    Text("Sound Effects")
                                        .foregroundColor(.white)
                                }
                            }
                            .tint(.teal)
                        }
                        .padding(20)
                        .background(Color.white.opacity(0.03))
                        .cornerRadius(18)
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(Color.white.opacity(0.08), lineWidth: 1)
                        )
                        
                        // Reset settings
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Danger Zone")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundColor(.red.opacity(0.9))
                            
                            Text("Wipe all contact configuration and connection history to start over.")
                                .font(.system(size: 12, design: .rounded))
                                .foregroundColor(.gray)
                            
                            Button(role: .destructive, action: {
                                if !state.isMuted { SoundEffect.click.play() }
                                showingResetAlert = true
                            }) {
                                Text("Reset Journey ⚠️")
                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.red.opacity(0.15))
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.red.opacity(0.3), lineWidth: 1)
                                    )
                            }
                        }
                        .padding(20)
                        .background(Color.white.opacity(0.03))
                        .cornerRadius(18)
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(Color.red.opacity(0.15), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    
                    Spacer()
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        if !state.isMuted { SoundEffect.click.play() }
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                }
            }
            .alert("Reset application?", isPresented: $showingResetAlert) {
                Button("Confirm Delete All", role: .destructive) {
                    if !state.isMuted { SoundEffect.success.play() }
                    state.resetApp()
                    dismiss()
                }
                Button("Cancel", role: .cancel) {
                    if !state.isMuted { SoundEffect.click.play() }
                }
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
