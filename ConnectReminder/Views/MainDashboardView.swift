import SwiftUI

import SwiftUI

struct MainDashboardView: View {
    @Environment(AppState.self) private var state
    
    @State private var showingAddSheet = false
    @State private var showingProfileSheet = false
    @State private var showingSettingsSheet = false
    @State private var selectedContact: Contact? = nil
    
    var sortedContacts: [Contact] {
        state.contacts.sorted { c1, c2 in
            let score1 = urgencyScore(for: c1)
            let score2 = urgencyScore(for: c2)
            if score1 != score2 {
                return score1 > score2
            }
            return c1.daysSinceLastConnection > c2.daysSinceLastConnection
        }
    }
    
    private func urgencyScore(for contact: Contact) -> Int {
        switch contact.status {
        case .overdue: return 3
        case .warning: return 2
        case .safe: return 1
        }
    }
    
    var body: some View {
        ZStack {
            // Celestial space background
            LinearGradient(
                colors: [Color(red: 0.04, green: 0.06, blue: 0.12), Color(red: 0.02, green: 0.02, blue: 0.04)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Nebula Background
            Circle()
                .fill(Color(red: 0.05, green: 0.58, blue: 0.53).opacity(0.08))
                .frame(width: 400, height: 400)
                .blur(radius: 90)
                .offset(x: -150, y: -200)
            
            VStack(spacing: 20) {
                // Header Bar
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Hello, \(state.userName)")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("\(state.contacts.filter({ $0.status == .overdue }).count) overdue reminders")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    // Glass tray buttons (minimum 44pt tap target size)
                    HStack(spacing: 12) {
                        Button(action: {
                            if !state.isMuted { SoundEffect.click.play() }
                            showingProfileSheet = true
                        }) {
                            Image(systemName: "person.crop.circle")
                               .font(.system(size: 20, weight: .semibold))
                               .foregroundColor(.white)
                               .frame(width: 44, height: 44)
                               .background(Color.white.opacity(0.05))
                               .clipShape(Circle())
                               .overlay(Circle().stroke(Color.white.opacity(0.1), lineWidth: 1))
                        }
                        
                        Button(action: {
                            if !state.isMuted { SoundEffect.click.play() }
                            showingSettingsSheet = true
                        }) {
                            Image(systemName: "gearshape")
                               .font(.system(size: 20, weight: .semibold))
                               .foregroundColor(.white)
                               .frame(width: 44, height: 44)
                               .background(Color.white.opacity(0.05))
                               .clipShape(Circle())
                               .overlay(Circle().stroke(Color.white.opacity(0.1), lineWidth: 1))
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                
                // Contact List Area
                ScrollView {
                    if state.contacts.isEmpty {
                        VStack(spacing: 20) {
                            Spacer().frame(height: 100)
                            
                            Image(systemName: "sparkles")
                                .font(.system(size: 52))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [Color(red: 0.05, green: 0.58, blue: 0.53), Color(red: 0.96, green: 0.62, blue: 0.04)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .shadow(color: Color(red: 0.05, green: 0.58, blue: 0.53).opacity(0.3), radius: 10)
                            
                            Text("Your Hearth is Silent")
                                .font(.system(size: 18, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            
                            Text("Add connections to start tracking your stars.")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 48)
                        }
                    } else {
                        VStack(spacing: 12) {
                            ForEach(sortedContacts) { contact in
                                ContactCard(
                                    contact: contact,
                                    onMarkConnected: {
                                        state.markConnected(contactId: contact.id)
                                    },
                                    onTapCard: {
                                        if !state.isMuted { SoundEffect.click.play() }
                                        selectedContact = contact
                                    }
                                )
                            }
                        }
                        .padding(.horizontal, 24)
                    }
                }
            }
            
            // FAB in bottom right
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        if !state.isMuted { SoundEffect.click.play() }
                        showingAddSheet = true
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 56, height: 56)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.05, green: 0.58, blue: 0.53), Color(red: 0.09, green: 0.68, blue: 0.83)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .clipShape(Circle())
                            .shadow(color: Color(red: 0.05, green: 0.58, blue: 0.53).opacity(0.4), radius: 12, x: 0, y: 4)
                            .overlay(
                                Circle().stroke(Color.white.opacity(0.15), lineWidth: 1)
                            )
                    }
                    .padding(.trailing, 24)
                    .padding(.bottom, 24)
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            AddConnectionView()
                .environment(state)
        }
        .sheet(isPresented: $showingProfileSheet) {
            ProfileView()
                .environment(state)
        }
        .sheet(isPresented: $showingSettingsSheet) {
            SettingsView()
                .environment(state)
        }
        .sheet(item: $selectedContact) { contact in
            ContactDetailView(contact: contact)
                .environment(state)
        }
    }
}

struct StatusRing: View {
    let status: Contact.ConnectionStatus
    @State private var isPulsing = false
    
    var body: some View {
        Circle()
            .stroke(
                statusColor.opacity(0.15),
                lineWidth: 4
            )
            .overlay(
                Circle()
                    .stroke(
                        statusColor,
                        style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: status == .warning ? [4, 4] : [])
                    )
            )
            .shadow(color: statusColor.opacity(0.6), radius: status == .overdue ? (isPulsing ? 10 : 3) : 2)
            .scaleEffect(status == .overdue ? (isPulsing ? 1.05 : 0.98) : 1.0)
            .frame(width: 44, height: 44)
            .onAppear {
                if status == .overdue {
                    withAnimation(
                        .easeInOut(duration: 1.2)
                        .repeatForever(autoreverses: true)
                    ) {
                        isPulsing = true
                    }
                }
            }
    }
    
    private var statusColor: Color {
        switch status {
        case .safe:
            return Color(red: 0.05, green: 0.58, blue: 0.53) // Aurora Teal
        case .warning:
            return Color(red: 0.96, green: 0.62, blue: 0.04) // Star Amber
        case .overdue:
            return Color(red: 0.39, green: 0.4, blue: 0.95) // Stardust Indigo
        }
    }
}

struct ContactCard: View {
    let contact: Contact
    let onMarkConnected: () -> Void
    let onTapCard: () -> Void
    
    var body: some View {
        Button(action: onTapCard) {
            HStack(spacing: 16) {
                ZStack {
                    StatusRing(status: contact.status)
                    
                    Text(String(contact.name.prefix(2)).uppercased())
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(contact.name)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Group {
                        switch contact.status {
                        case .safe:
                            Text("Safe • Connected \(Int(contact.daysSinceLastConnection))d ago")
                                .foregroundColor(.gray)
                        case .warning:
                            Text("Warning • Remind every \(contact.intervalDays)d")
                                .foregroundColor(.orange)
                        case .overdue:
                            Text("\(Int(contact.overdueDays))d overdue")
                                .foregroundColor(Color(red: 0.6, green: 0.6, blue: 1.0))
                                .fontWeight(.bold)
                        }
                    }
                    .font(.system(size: 12))
                }
                
                Spacer()
                
                Button(action: onMarkConnected) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 26))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color(red: 0.05, green: 0.58, blue: 0.53), Color(red: 0.96, green: 0.62, blue: 0.04)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                        .shadow(color: Color(red: 0.05, green: 0.58, blue: 0.53).opacity(0.4), radius: 6)
                }
                .buttonStyle(.plain)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.white.opacity(0.02))
                    .background(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Color.white.opacity(0.08), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    MainDashboardView()
        .environment(AppState())
}
