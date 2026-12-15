# AutoDrop iOS Keyboard (native extension)

This is a native iOS Custom Keyboard Extension source starter for the Yalla Ludo workflow.

## What it does
- QWERTY keyboard with a compact AutoDrop ON/OFF switch.
- ON: tapped keys insert text into the active app's text field through Apple's `textDocumentProxy`.
- OFF: key taps are ignored.
- Backspace, space, return, and next-keyboard controls.

## Important iOS limits
- iOS custom keyboards can insert text only into the currently focused text field. They cannot tap Yalla Ludo's Send button, display a floating overlay above another app, or force themselves open.
- A containing iOS app + Keyboard Extension target must be created in Xcode, signed with an Apple Developer team, and installed on the iPhone. GitHub Pages cannot install a keyboard.
- This starter does not request Full Access or send data over the network.

## Add to an Xcode project
1. On a Mac, create an iOS App project named AutoDrop.
2. File > New > Target > Custom Keyboard Extension; name it AutoDropKeyboard.
3. Replace the extension's generated `KeyboardViewController.swift` with the file in this folder.
4. Keep the generated extension Info.plist and set `NSExtensionPointIdentifier` to `com.apple.keyboard-service`.
5. Build and install the containing app on the iPhone, then Settings > General > Keyboard > Keyboards > Add New Keyboard > AutoDrop.
6. In Yalla Ludo, focus its chat input and switch keyboards using the globe key.

## User interaction
The ON/OFF switch is inside the keyboard at the top-right. This is the supported iOS design; a floating side switch over Yalla Ludo is not permitted for third-party keyboards.
