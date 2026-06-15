import SwiftUI

struct ContactDetailView: View {
    @Environment(AppState.self) private var state
    @Environment(\.dismiss) private var dismiss
    
    let contact: Contact
    
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var phone: String = ""
    @State private var zalo: String = ""
    @State private var facebook: String = ""
    @State private var intervalDays: Int = 7
    @State private var showingDeleteAlert = false
    
    let intervals = [1, 7, 14, 30]
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.05, green: 0.05, blue: 0.12), Color(red: 0.02, green: 0.02, blue: 0.05)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Quick Connect Card
                        if (contact.phone != nil && !contact.phone!.isEmpty) ||
                           (contact.email != nil && !contact.email!.isEmpty) ||
                           (contact.zalo != nil && !contact.zalo!.isEmpty) ||
                           (contact.facebook != nil && !contact.facebook!.isEmpty) {
                            VStack(spacing: 16) {
                                Text("Quick Connect")
                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.8))
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                
                                HStack(spacing: 20) {
                                    // Phone call button
                                    if let phone = contact.phone, !phone.isEmpty {
                                        connectButton(systemName: "phone.fill", label: "Call", color: .teal) {
                                            openURL(string: "tel://\(cleanPhoneNumber(phone))")
                                        }
                                        
                                        connectButton(systemName: "message.fill", label: "SMS", color: .green) {
                                            openURL(string: "sms://\(cleanPhoneNumber(phone))")
                                        }
                                    }
                                    
                                    // Zalo button
                                    if let zalo = contact.zalo, !zalo.isEmpty {
                                        connectButton(systemName: "bubble.left.and.bubble.right.fill", label: "Zalo", color: .blue) {
                                            openURL(string: zaloURL(zalo))
                                        }
                                    }
                                    
                                    // Facebook button
                                    if let facebook = contact.facebook, !facebook.isEmpty {
                                        connectButton(systemName: "f.circle.fill", label: "Facebook", color: .indigo) {
                                            openURL(string: facebookURL(facebook))
                                        }
                                    }
                                    
                                    // Email button
                                    if let email = contact.email, !email.isEmpty {
                                        connectButton(systemName: "envelope.fill", label: "Email", color: .orange) {
                                            openURL(string: "mailto:\(email)")
                                        }
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .center)
                            }
                            .padding(20)
                            .background(Color.white.opacity(0.02))
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                            )
                        }
                        
                        // Contact Info & Edit Card
                        VStack(spacing: 16) {
                            Text("Edit details")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("NAME")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.5))
                                TextField("Name", text: $name)
                                    .padding(.vertical, 8)
                                    .foregroundColor(.white)
                                    .onChange(of: name) { oldValue, newValue in
                                        if newValue.count > 20 {
                                            name = String(newValue.prefix(20))
                                        }
                                    }
                                Divider().background(Color.white.opacity(0.1))
                            }
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("EMAIL")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.5))
                                TextField("Email (Optional)", text: $email)
                                    .padding(.vertical, 8)
                                    .foregroundColor(.white)
                                    .textInputAutocapitalization(.never)
                                    .keyboardType(.emailAddress)
                                Divider().background(Color.white.opacity(0.1))
                            }
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("PHONE")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.5))
                                TextField("Phone (Optional)", text: $phone)
                                    .padding(.vertical, 8)
                                    .foregroundColor(.white)
                                    .keyboardType(.phonePad)
                                Divider().background(Color.white.opacity(0.1))
                            }
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("ZALO")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.5))
                                TextField("Zalo Phone or Username (Optional)", text: $zalo)
                                    .padding(.vertical, 8)
                                    .foregroundColor(.white)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                                Divider().background(Color.white.opacity(0.1))
                            }
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("FACEBOOK")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.5))
                                TextField("Facebook Link or Username (Optional)", text: $facebook)
                                    .padding(.vertical, 8)
                                    .foregroundColor(.white)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                                    .keyboardType(.URL)
                                Divider().background(Color.white.opacity(0.1))
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("REMINDER INTERVAL")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.5))
                                Picker("Interval", selection: $intervalDays) {
                                    ForEach(intervals, id: \.self) { days in
                                        Text("\(days)d").tag(days)
                                    }
                                }
                                .pickerStyle(.segmented)
                            }
                        }
                        .padding(20)
                        .background(Color.white.opacity(0.02))
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.08), lineWidth: 1)
                        )
                        
                        // Check-in history logs
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Connection History Log")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                            
                            if contact.connectionHistory.isEmpty {
                                Text("No check-in logs yet.")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                    .padding(.vertical, 8)
                            } else {
                                VStack(alignment: .leading, spacing: 10) {
                                    ForEach(contact.connectionHistory.reversed(), id: \.self) { date in
                                        HStack(spacing: 12) {
                                            Circle()
                                                .fill(Color(red: 0.05, green: 0.58, blue: 0.53))
                                                .frame(width: 8, height: 8)
                                            
                                            Text(formatDate(date))
                                                .font(.system(size: 13, design: .monospaced))
                                                .foregroundColor(.white.opacity(0.7))
                                        }
                                    }
                                }
                            }
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.white.opacity(0.02))
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.08), lineWidth: 1)
                        )
                        
                        // Delete Button
                        Button(role: .destructive, action: {
                            if !state.isMuted { SoundEffect.click.play() }
                            showingDeleteAlert = true
                        }) {
                            Text("Delete Connection")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(.red)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.red.opacity(0.1))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.red.opacity(0.2), lineWidth: 1)
                                )
                        }
                    }
                    .padding(24)
                }
            }
            .navigationTitle(contact.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        if !state.isMuted { SoundEffect.click.play() }
                        dismiss()
                    }
                    .foregroundColor(.gray)
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        let safeEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
                        let safePhone = phone.trimmingCharacters(in: .whitespacesAndNewlines)
                        let safeZalo = zalo.trimmingCharacters(in: .whitespacesAndNewlines)
                        let safeFacebook = facebook.trimmingCharacters(in: .whitespacesAndNewlines)
                        state.updateContact(
                            contactId: contact.id,
                            name: name,
                            email: safeEmail.isEmpty ? nil : safeEmail,
                            phone: safePhone.isEmpty ? nil : safePhone,
                            zalo: safeZalo.isEmpty ? nil : safeZalo,
                            facebook: safeFacebook.isEmpty ? nil : safeFacebook,
                            intervalDays: intervalDays
                        )
                        if !state.isMuted { SoundEffect.success.play() }
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .foregroundColor(.teal)
                }
            }
            .alert("Delete connection with \(contact.name)?", isPresented: $showingDeleteAlert) {
                Button("Delete", role: .destructive) {
                    state.deleteContact(contactId: contact.id)
                    if !state.isMuted { SoundEffect.success.play() }
                    dismiss()
                }
                Button("Cancel", role: .cancel) {
                    if !state.isMuted { SoundEffect.click.play() }
                }
            }
            .onAppear {
                name = contact.name
                email = contact.email ?? ""
                phone = contact.phone ?? ""
                zalo = contact.zalo ?? ""
                facebook = contact.facebook ?? ""
                intervalDays = contact.intervalDays
            }
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    @ViewBuilder
    private func connectButton(systemName: String, label: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: {
            if !state.isMuted { SoundEffect.click.play() }
            action()
            // Automatically record check-in
            state.markConnected(contactId: contact.id)
        }) {
            VStack(spacing: 8) {
                Image(systemName: systemName)
                    .font(.system(size: 20))
                    .foregroundColor(.white)
                    .frame(width: 48, height: 48)
                    .background(color.opacity(0.2))
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(color.opacity(0.4), lineWidth: 1)
                    )
                
                Text(label)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.white.opacity(0.6))
            }
            .frame(width: 54, height: 70)
        }
        .buttonStyle(.plain)
    }
    
    private func cleanPhoneNumber(_ phone: String) -> String {
        return phone.filter { "+0123456789".contains($0) }
    }
    
    private func zaloURL(_ zalo: String) -> String {
        let clean = zalo.trimmingCharacters(in: .whitespacesAndNewlines)
        if clean.lowercased().hasPrefix("http://") || clean.lowercased().hasPrefix("https://") {
            return clean
        }
        let stripped = clean.replacingOccurrences(of: " ", with: "")
                            .replacingOccurrences(of: "-", with: "")
                            .replacingOccurrences(of: "(", with: "")
                            .replacingOccurrences(of: ")", with: "")
        return "https://zalo.me/\(stripped)"
    }
    
    private func facebookURL(_ facebook: String) -> String {
        let clean = facebook.trimmingCharacters(in: .whitespacesAndNewlines)
        if clean.lowercased().hasPrefix("http://") || clean.lowercased().hasPrefix("https://") {
            return clean
        }
        let stripped = clean.replacingOccurrences(of: " ", with: "")
        return "https://facebook.com/\(stripped)"
    }
    
    private func openURL(string: String) {
        guard let url = URL(string: string) else { return }
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }
}
