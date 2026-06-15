import SwiftUI
import Contacts

struct AddConnectionView: View {
    @Environment(AppState.self) private var state
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var phone: String = ""
    @State private var zalo: String = ""
    @State private var facebook: String = ""
    @State private var intervalDays: Int = 7
    @State private var showingContactPicker = false
    
    let intervals = [1, 7, 14, 30]
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background gradient matching the theme
                LinearGradient(
                    colors: [Color(red: 0.05, green: 0.05, blue: 0.12), Color(red: 0.02, green: 0.02, blue: 0.05)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    ScrollView {
                        VStack(spacing: 20) {
                            // Import Contacts Button
                            Button(action: {
                                if !state.isMuted { SoundEffect.click.play() }
                                showingContactPicker = true
                            }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "person.crop.circle.badge.plus")
                                        .font(.system(size: 16))
                                    Text("Import from Phone Contacts")
                                        .font(.system(size: 14, weight: .bold, design: .rounded))
                                }
                                .foregroundColor(.teal)
                                .padding(.vertical, 12)
                                .frame(maxWidth: .infinity)
                                .background(Color.white.opacity(0.04))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.teal.opacity(0.3), lineWidth: 1)
                                )
                            }
                            .buttonStyle(.plain)
                            .sheet(isPresented: $showingContactPicker) {
                                ContactPickerView { cnContact in
                                    importContact(cnContact)
                                }
                            }
                            
                            // Name Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("NAME")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(.white.opacity(0.6))
                                    .tracking(1.5)
                                
                                TextField("Enter contact name", text: $name)
                                    .padding()
                                    .background(Color.white.opacity(0.03))
                                    .cornerRadius(12)
                                    .foregroundColor(.white)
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
                            
                            // Email Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("EMAIL (OPTIONAL)")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(.white.opacity(0.6))
                                    .tracking(1.5)
                                
                                TextField("Enter email address", text: $email)
                                    .padding()
                                    .background(Color.white.opacity(0.03))
                                    .cornerRadius(12)
                                    .foregroundColor(.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                    )
                                    .textInputAutocapitalization(.never)
                                    .keyboardType(.emailAddress)
                            }
                            
                            // Phone Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("PHONE (OPTIONAL)")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(.white.opacity(0.6))
                                    .tracking(1.5)
                                
                                TextField("Enter phone number", text: $phone)
                                    .padding()
                                    .background(Color.white.opacity(0.03))
                                    .cornerRadius(12)
                                    .foregroundColor(.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                    )
                                    .keyboardType(.phonePad)
                            }
                            
                            // Zalo Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("ZALO (PHONE OR USERNAME - OPTIONAL)")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(.white.opacity(0.6))
                                    .tracking(1.5)
                                
                                TextField("Enter Zalo phone or username", text: $zalo)
                                    .padding()
                                    .background(Color.white.opacity(0.03))
                                    .cornerRadius(12)
                                    .foregroundColor(.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                    )
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                            }
                            
                            // Facebook Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("FACEBOOK (LINK OR USERNAME - OPTIONAL)")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(.white.opacity(0.6))
                                    .tracking(1.5)
                                
                                TextField("Enter Facebook link or username", text: $facebook)
                                    .padding()
                                    .background(Color.white.opacity(0.03))
                                    .cornerRadius(12)
                                    .foregroundColor(.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                    )
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                                    .keyboardType(.URL)
                            }
                            
                            // Interval Days Picker
                            VStack(alignment: .leading, spacing: 8) {
                                Text("REMINDER INTERVAL")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(.white.opacity(0.6))
                                    .tracking(1.5)
                                
                                Picker("Interval (Days)", selection: $intervalDays) {
                                    ForEach(intervals, id: \.self) { days in
                                        Text("\(days) \(days == 1 ? "Day" : "Days")").tag(days)
                                    }
                                }
                                .pickerStyle(.segmented)
                                .padding(4)
                                .background(Color.white.opacity(0.03))
                                .cornerRadius(12)
                            }
                        }
                        .padding(24)
                        .background(
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.white.opacity(0.01))
                                .background(.ultraThinMaterial)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 24)
                                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                )
                        )
                        .padding(.horizontal, 24)
                        .padding(.top, 16)
                    }
                    
                    // Action Button
                    Button(action: {
                        let safeEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
                        let safePhone = phone.trimmingCharacters(in: .whitespacesAndNewlines)
                        let safeZalo = zalo.trimmingCharacters(in: .whitespacesAndNewlines)
                        let safeFacebook = facebook.trimmingCharacters(in: .whitespacesAndNewlines)
                        
                        state.addContact(
                            name: name,
                            email: safeEmail.isEmpty ? nil : safeEmail,
                            phone: safePhone.isEmpty ? nil : safePhone,
                            zalo: safeZalo.isEmpty ? nil : safeZalo,
                            facebook: safeFacebook.isEmpty ? nil : safeFacebook,
                            intervalDays: intervalDays
                        )
                        
                        if !state.isMuted {
                            SoundEffect.success.play()
                        }
                        dismiss()
                    }) {
                        Text("Save Connection")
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
                            .shadow(color: Color(red: 0.05, green: 0.58, blue: 0.53).opacity(0.35), radius: 10, x: 0, y: 4)
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle("Add Connection")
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
        }
    }
    
    private func importContact(_ contact: CNContact) {
        // 1. Name
        let fullName = CNContactFormatter.string(from: contact, style: .fullName)?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        self.name = fullName.isEmpty ? "\(contact.givenName) \(contact.familyName)".trimmingCharacters(in: .whitespacesAndNewlines) : fullName
        if self.name.count > 20 {
            self.name = String(self.name.prefix(20))
        }
        
        // 2. Phone
        if let firstPhone = contact.phoneNumbers.first?.value.stringValue {
            self.phone = firstPhone
        }
        
        // 3. Email
        if let firstEmail = contact.emailAddresses.first?.value as String? {
            self.email = firstEmail
        }
        
        // 4. Zalo
        var foundZalo = ""
        for im in contact.instantMessageAddresses {
            let service = im.value.service.lowercased()
            if service.contains("zalo") {
                foundZalo = im.value.username
                break
            }
        }
        if foundZalo.isEmpty {
            for sp in contact.socialProfiles {
                let service = sp.value.service.lowercased()
                if service.contains("zalo") {
                    foundZalo = sp.value.username.isEmpty ? sp.value.urlString : sp.value.username
                    break
                }
            }
        }
        if !foundZalo.isEmpty {
            self.zalo = foundZalo
        }
        
        // 5. Facebook
        var foundFb = ""
        for sp in contact.socialProfiles {
            let service = sp.value.service.lowercased()
            if service.contains("facebook") || service.contains("fb") {
                foundFb = sp.value.username.isEmpty ? sp.value.urlString : sp.value.username
                break
            }
        }
        if foundFb.isEmpty {
            for im in contact.instantMessageAddresses {
                let service = im.value.service.lowercased()
                if service.contains("facebook") || service.contains("fb") {
                    foundFb = im.value.username
                    break
                }
            }
        }
        if !foundFb.isEmpty {
            self.facebook = foundFb
        }
    }
}
