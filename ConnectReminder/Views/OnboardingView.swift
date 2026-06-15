import SwiftUI

struct OnboardingView: View {
    @Environment(AppState.self) private var state
    @State private var name: String = ""
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            // Celestial dark space background
            LinearGradient(
                colors: [Color(red: 0.04, green: 0.06, blue: 0.12), Color(red: 0.02, green: 0.02, blue: 0.04)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Glowing nebula decoration
            Circle()
                .fill(Color(red: 0.05, green: 0.58, blue: 0.53).opacity(0.12)) // Aurora Teal glow
                .frame(width: 320, height: 320)
                .blur(radius: 70)
                .offset(x: -80, y: -180)
            
            Circle()
                .fill(Color(red: 0.96, green: 0.62, blue: 0.04).opacity(0.06)) // Amber glow
                .frame(width: 280, height: 280)
                .blur(radius: 80)
                .offset(x: 120, y: 150)
            
            VStack(spacing: 28) {
                Spacer()
                
                // Card Container (Frosted Glass)
                VStack(spacing: 24) {
                    VStack(spacing: 8) {
                        Text("Welcome Home")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        Text("Tell us your name to start your journey.")
                            .font(.system(size: 14, weight: .regular, design: .default))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 16)
                    }
                    .scaleEffect(isAnimating ? 1.0 : 0.96)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("YOUR NAME")
                            .font(.system(size: 11, weight: .bold, design: .default))
                            .foregroundColor(.white.opacity(0.6))
                            .tracking(1.5)
                        
                        TextField("Your Name", text: $name)
                            .padding()
                            .background(Color.white.opacity(0.04))
                            .cornerRadius(12)
                            .foregroundColor(.white)
                            .font(.system(size: 16, design: .default))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                            )
                            .onChange(of: name) { oldValue, newValue in
                                if newValue.count > 20 {
                                    name = String(newValue.prefix(20))
                                }
                            }
                    }
                    
                    // Start Button
                    Button(action: {
                        if !state.isMuted {
                            SoundEffect.success.play()
                        }
                        state.selectUser(name: name)
                    }) {
                        Text("Start Connecting")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.05, green: 0.58, blue: 0.53), Color(red: 0.96, green: 0.62, blue: 0.04)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                            .shadow(color: Color(red: 0.05, green: 0.58, blue: 0.53).opacity(0.35), radius: 12, x: 0, y: 4)
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding(28)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.white.opacity(0.02))
                        .background(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 24)
                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                        )
                )
                
                Spacer()
                Spacer()
            }
            .padding(24)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.6)) {
                isAnimating = true
            }
        }
    }
}

#Preview {
    OnboardingView()
        .environment(AppState())
}
