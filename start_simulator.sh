#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "===================================================="
# Changed to Connect Reminder
echo "🔔 Starting Connect Reminder Simulator Script 🔔"
echo "===================================================="

# 1. Regenerate Xcode project using XcodeGen
echo "⚙️  Regenerating Xcode project..."
xcodegen generate

# 2. Build the app target for iOS Simulator
echo "🏗️  Building the app for Simulator..."
xcodebuild -project ConnectReminder.xcodeproj \
           -scheme ConnectReminder \
           -sdk iphonesimulator \
           -derivedDataPath build_folder \
           -quiet \
           build

echo "✅ Build completed successfully!"

# 3. Open the Simulator application
echo "📱 Opening iOS Simulator..."
open -a Simulator

# 4. Ensure a simulator device is booted
echo "⏳ Checking for booted simulator..."
sleep 2

booted_device=$(xcrun simctl list devices | grep "Booted" | head -n 1)
if [ -z "$booted_device" ]; then
    echo "⚠️  No booted simulator found. Booting iPhone 17 Pro..."
    xcrun simctl boot "iPhone 17 Pro" || true
    sleep 3
else
    echo "📱 Found booted simulator: $booted_device"
fi

# 5. Install the built .app bundle onto the booted simulator
echo "📥 Installing ConnectReminder.app..."
xcrun simctl install booted build_folder/Build/Products/Debug-iphonesimulator/ConnectReminder.app

# 6. Launch the application
echo "🚀 Launching Connect Reminder (com.nhannguyen.ConnectReminder)..."
xcrun simctl launch booted com.nhannguyen.ConnectReminder

echo "===================================================="
echo "🎉 Application started successfully in Simulator! 🎉"
echo "===================================================="
