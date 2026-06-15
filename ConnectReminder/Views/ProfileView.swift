import SwiftUI

struct ProfileView: View {
    @Environment(AppState.self) private var state
    @State private var tempName: String = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.05, green: 0.05, blue: 0.1).ignoresSafeArea()
                
                VStack(spacing: 24) {
                    // Avatar & Name Card
                    VStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.badge.checkmark")
                            .font(.system(size: 64))
                            .foregroundColor(.blue)
                            .shadow(color: .blue.opacity(0.3), radius: 10)
                        
                        TextField("Your name", text: $tempName)
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.03))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                            )
                            .frame(width: 240)
                            .onChange(of: tempName) { oldValue, newValue in
                                if newValue.count > 20 {
                                    tempName = String(newValue.prefix(20))
                                }
                            }
                            .onSubmit {
                                saveName()
                            }
                    }
                    .padding(24)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.white.opacity(0.02))
                            .overlay(
                                RoundedRectangle(cornerRadius: 24)
                                    .stroke(Color.white.opacity(0.05), lineWidth: 1)
                            )
                    )
                    
                    // Metrics Card
                    VStack(spacing: 12) {
                        HStack {
                            Text("Total contacts:")
                                .foregroundColor(.gray)
                            Spacer()
                            Text("\(state.contacts.count)")
                                .font(.system(size: 16, weight: .bold, design: .monospaced))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(20)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.02))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.white.opacity(0.05), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 24)
                    
                    Spacer()
                }
                .padding(.top, 24)
            }
            .navigationTitle("Profile")
            .onAppear {
                tempName = state.userName
            }
            .onDisappear {
                saveName()
            }
        }
    }
    
    private func saveName() {
        let trimmed = tempName.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmed.isEmpty && trimmed != state.userName {
            state.selectUser(name: trimmed)
        }
    }
}

#Preview {
    ProfileView()
        .environment(AppState())
}
