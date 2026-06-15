import SwiftUI

struct MainDashboardView: View {
    @Environment(AppState.self) private var state
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Tab 1: Contacts List
            NavigationStack {
                ZStack {
                    Color(red: 0.05, green: 0.05, blue: 0.1).ignoresSafeArea()
                    
                    VStack(spacing: 20) {
                        if state.contacts.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "person.badge.plus")
                                    .font(.system(size: 48))
                                    .foregroundColor(.gray)
                                
                                Text("No contacts yet")
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                
                                Text("Add friends or family to start tracking connections.")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 40)
                            }
                        } else {
                            List {
                                ForEach(state.contacts) { contact in
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(contact.name)
                                                .font(.system(size: 16, weight: .bold))
                                                .foregroundColor(.white)
                                            Text("Remind every \(contact.intervalDays) days")
                                                .font(.system(size: 12))
                                                .foregroundColor(.gray)
                                        }
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.gray)
                                    }
                                    .listRowBackground(Color.white.opacity(0.02))
                                }
                            }
                            .scrollContentBackground(.hidden)
                        }
                    }
                }
                .navigationTitle("Contacts")
                .toolbar {
                    ToolbarItem(placement: .primaryAction) {
                        Button(action: {
                            SoundEffect.click.play()
                            // Action to add contact
                            state.addContact(name: "Contact \(state.contacts.count + 1)", email: nil, phone: nil, intervalDays: 7)
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
            .tabItem {
                Label("Contacts", systemImage: "person.3.fill")
            }
            .tag(0)
            
            // Tab 2: Profile View
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle.fill")
                }
                .tag(1)
            
            // Tab 3: Settings View
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
        }
        .tint(.blue)
    }
}

#Preview {
    MainDashboardView()
        .environment(AppState())
}
