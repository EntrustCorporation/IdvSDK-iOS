## 100.21.1

### Fixed

- Fixed a bug where document videos were captured when not required
- Fixed Namibia, Central African Republic, Lesotho, Somalia, Suriname and Trinidad and Tobago missing from the country list in the country and document selection screens
- Fixed the missing Trinidad and Tobago flag in the country selection screen
- Fixed the theme branding not being shown on the document, selfie and motion capture screens
- Fixed VoiceOver not announcing the error message when an NFC chip scan fails, and added an error or success prefix to the NFC scan sheet announcements
- Permission screen banners now use the info style and read as Information
- Fixed the theme branding (text and SVG logo) not being shown in the footer of native screens, such as the welcome screen
- Fixed Classic steps with a custom `key` missing from the `onComplete` results.
- Connectivity failures, such as starting the SDK offline, now end the flow with `networkException` instead of `initialisationInvalid` or `genericException`, matching Android.

## 100.21.0

### Added

- Added a new NFC variant NFCEmbeddedOpenSSL which links OpenSSL statically

### Changed

- `IdvErrorType` now has `String` raw values that match the Android `ErrorType` names, for example `IdvErrorType.apiError.rawValue == "ApiError"`. When encoded to JSON, `IdvError.type` is that string (`"type":"ApiError"`) instead of a nested object (`"type":{"apiError":{}}`), the same as Android and the Capture API schema.

### Fixed

- The info, neutral and warning banners now show the design system's information icon instead of the system `info.circle` symbol.
- Fix a rare crash when a Motion or document video recording is restarted or cancelled
- Fixed NFC failing to start for custom documents
- Used the classified type of custom documents for NFC reading
- Fixed VoiceOver announcements of document quality warnings
- Added VoiceOver announcement of the document scanning status
- Hid the NFC scan progress dots while VoiceOver is active
- Improved VoiceOver accessibility of the document upload screen
- Fixed VoiceOver not reading the result count in the country search
- Fix a crash when tapping two document types at the same time, or the same one repeatedly, on the document selection screen
- Fix crashes that could occur while reading a document's NFC chip
- Fix links in custom text not showing as tappable links in list items, such as the tips on the document intro screen
- Declared the OpenSSL file timestamp API in the NFCEmbeddedOpenSSL manifest
- Fixed the `navigation` configuration being ignored by native capture modules.

## 100.20.0

### Changed

- Optimised internal module interfaces to reduce SDK install size
- Reduced the SDK size by removing unused code from its internal frameworks
- Optimised JSON encoding structure of internal types to reduce SDK size
- Updated the Trial app icon to the latest Entrust branding.
- Web modules in this release use Web SDK version 14.90.0.

### Fixed

- Fix Motion capture occasionally failing to upload when the last head movement is completed just before the time limit
- Fix Motion capture occasionally failing to upload if the app went to the background after the head turns were completed
- Announce the meaning of the icon next to information, warning and error banners to VoiceOver users, before the banner content.
- Fix the "Issuing country" label on the document selection screen being announced as a heading by VoiceOver. It is now read as regular text.
- Fixed incorrect feedback shown during document capture when the document is cut off.
- Fixed the NFC PIN step not showing for Romanian ID cards
- Fixed NFC chip response integrity check for AES secure messaging
- Fixed a rare crash when returning to a screen with a looping video
- Fix Classic flows not returning the document result for generic and single-sided documents. Generic documents are reported as the new DocumentType.genericDocument.
- FactoryKit and MRZParserKit are no longer exposed by the SDK or added to the host app's Swift package dependencies, so apps can use their own Factory version.
- Classic Proof of Address step now returns a ProofOfAddressCaptureResult in onComplete.

## 100.19.0

### Added

- Web module screens now show translation overrides from the host app's `EntrustIDVLocalizable` strings file.

### Changed

- The NFC PIN input is now announced by VoiceOver as a secure text field, and its keyboard is no longer brought up automatically while VoiceOver is running so the screen title and instructions are read first
- The show/hide PIN button on the NFC PIN screen is now exposed to VoiceOver, with a translated label that changes with its state
- VoiceOver now announces the NFC chip blocked screen's "Government portal" button as an external link
- NFC now links OpenSSL from the krzyzanowskim/OpenSSL Swift package
- Web modules in this release use Web SDK version 3.44.

### Fixed

- Fixed the document selection screen being skipped when the only preferred document is a custom document. When the disable_doc_selection_skip_for_custom_documents feature flag is enabled, the selection screen is now shown instead.
- Added a privacy manifest (PrivacyInfo.xcprivacy) to the NFC framework

## 100.18.1

### Fixed

- Added a privacy manifest (PrivacyInfo.xcprivacy) to the NFC framework

## 100.18.0

### Added

- SDK strings can now be overridden from an `EntrustIDVLocalizable` string table (`.strings` or `.xcstrings`) in the host app. Keys missing from bundled translations fall back to the CDN instead of showing the raw key.
- Tapping a link in SDK text now shows a confirmation dialog before leaving the SDK for the external browser. The link only opens if the user confirms. The dialog copy can be customised through `Localisation.overrides` using the `common.generic.external_link_confirmation.title`, `.body`, `.open_link` and `.cancel` keys.
- Tapping a link in SDK text, or a browser-target link in a web module, now opens it in an in-app browser (SFSafariViewController) by default, keeping the user inside the host app. Accounts configured to open links in the external browser keep opening them there, with the confirmation dialog for links in SDK text.

### Fixed

- Fix links on the consent screen not opening when tapped. They now open in the device's browser.
- Fixed an NFC crash that could occur when the host app also bundles OpenSSL
- Fixed document auto-capture occasionally getting stuck on "Hold still" on lower end devices
- The clear button in the country search now has a localised accessibility label instead of the English "Clear Search".

## 100.17.0

### Added

- Error messages for unsuccessful network requests now include the HTTP status code, for example "NetworkError. Unsuccessful request (HTTP 413)"

### Changed

- Upgraded the OpenSSL library embedded for NFC from the end-of-life 1.1.1 series to 3.5.7 LTS

### Fixed

- Fixed Motion capture occasionally failing to upload after the face was realigned
- Fixed NFC chip detection for French national identity cards

## 100.16.0

### Added

- Added a native Retry module, replacing the web-hosted retry screen when it is linked
- SDK copy can now include a `<link href="https://...">text</link>` tag, rendered as a tappable link that opens in the system browser. Unsupported tags or non-https URLs render as plain text.

### Fixed

- Fixed country names in the country and document selection screens being inconsistent with Android and Web.

## 100.15.0

### Added

- Add EntrustIdvTrial native module to Package.swift file

### Changed

- Capture videos are now stored in a protected location on device and removed automatically once they are no longer needed

### Fixed

- Fixed a white bar appearing above the camera preview on the Motion and Selfie capture screens when the intro screen is disabled
- NFC scanning now correctly handles all document types identified as NFC-capable.
- Fixed an issue where document capture could show a connection error when the document video failed to record.
- Hosted capture modules now run in a non-persistent WebKit data store, and SDK network requests no longer write to the on-disk URL cache, so no session data is left in the app's container.
- Released frameworks no longer embed absolute file paths from the machine that built them.
- Debug symbols now ship as a separate `<Framework>-<version>.dSYMs.zip` download instead of inside the xcframework.

## 100.14.2

### Fixed

- Fixed Motion Randomness uploading incorrect or empty head turn metadata, which could cause checks to be incorrectly rejected

## 100.14.1

### Fixed

- The passport capture screen now shows the "Photo page" title instead of "Front side".

## 100.14.0

### Changed

- Network retries can now be disabled, and a new `MaxRetryAttemptsReachedError` error reports every error encountered once retries are exhausted instead of only the last one.
- A configuration load that fails every retry now reports the underlying reason rather than a bare "Failed to load configuration".

### Fixed

- Fixed locales with a script subtag (for example zh_Hans, zh_Hant and sr_Latn) failing to load translations and terminating the flow with a generic error

## 100.13.3

### Fixed

- Fixed the Motion capture progress indicator rendering incorrectly on iOS 15 and iOS 16
- Improved Motion Randomness capture by allowing brief face misalignment without restarting the sequence
- Fixed document capture becoming stuck with no way to continue when the exit confirmation was dismissed after a document had been captured
- Document upload failures are now reported to the SDK logs, so a failed upload can be diagnosed from a log capture
- Fixed a crash while recording video when the system could not keep pace with the capture frame rate
- Fixed a crash when a video recording was finalised more than once
- Fixed the SDK staying on screen indefinitely when the exit confirmation was shown while a capture was completing, leaving the user unable to leave the flow
- Fixed the Motion capture hanging after the app was backgrounded mid-challenge, which left the recording stuck on "Recording complete" and never uploaded it

## 100.13.2

### Fixed

- Fixed the error icon on the document capture error screen not having a text alternative, so screen reader users now hear "Error" announced before the error title
- Fixed the hide_country_flags setting being ignored on the country selection screen
- Fixed document capture settings resetting to their defaults when the configuration contains an unrecognised value

## 100.13.1

### Changed

- Reduced the size of the CaptureContract framework by around 30% by no longer shipping capture module contracts that only exist on Web.

### Fixed

- Fixed a crash when exiting the flow while a capture was being uploaded
- Fixed a crash that could occur when the camera was started or stopped while it was being reconfigured
- Fixed a crash during capture on some iOS 15 devices
- Fixed an intermittent crash that could occur while reading an NFC document.
- Fixed a crash that could occur while upcoming capture steps were being prepared in the background

## 100.13.0

### Changed

- Reduced the Core framework by 52 KB by linking the MRZ parser against the Document module, which is the only module that uses it. Integrations that do not include Document no longer carry it.
- Reduced the Document module size by 41.6 MB by rasterising country flags at the size they are displayed
- Reduced the size of every released framework by stripping local symbols from the shipped binaries. A core-only integration is now around 1 MB smaller to install and 0.13 MB smaller to download, and each capture module shrinks by a further 8-19%.

## 100.12.1

### Fixed

- Fixed a crash when retrying Motion capture
- Fixed a bug where the document auto-capture scan would fail with a connection error.
- Fixed an accessibility issue where VoiceOver did not announce the search field name when typing in the country selection screen.
- Fixed VoiceOver on the Document Selection screen announcing the screen header and section headers before landing on the previously selected country row when returning from Country Selection.

## 100.12.0

### Fixed

- Fix VoiceOver reading hidden Back and Exit buttons on the camera permission primer screen
- VoiceOver focus now returns to the row that was activated ("Issuing country/region", or a document type such as "Passport" or "National identity card") on the document selection screen after the country picker or the scan screen is dismissed, instead of jumping back to the screen's heading.

## 100.11.0

### Changed

- Error icons on error screens now announce their meaning to VoiceOver, providing screen reader users with the same visual error context as sighted users.

### Fixed

- Fixed the decorative illustration in the document capture "Need help?" carousel being announced by VoiceOver as an unlabelled element, so the sheet now follows a meaningful reading order.
- Fixed the country search placeholder text (e.g. "Search for country") rendering with insufficient colour contrast against its background, which failed WCAG 2.1 AA 1.4.3 Contrast (Minimum) and could disadvantage low vision and colour blind users
- Screen readers now announce the advisory icon's meaning (for example "Information:") before the banner text on the Motion intro screen, so the icon's visual shorthand is no longer lost to assistive technology.
- Fixed intro screen animation being exposed as two separate VoiceOver elements
- Added distinct accessibility descriptions for Motion randomness and classic variants

## 100.10.0

### Added

- Adds on-device image quality assessment for Motion capture, checking frame sharpness, brightness and contrast before/during recording
- Add tracking for navigationBackEvent event when the user navigates to a previous screen

### Fixed

- Fixed an occasional crash during document capture when scanning the back side of a document.
- Fixed "Start scan" button on the document's manual capture flow not responding to custom colour and border radius token overrides.
- Fix the font weight of the list section title on the document selection screen
- Fixed a crash that could occur during the verification flow when web module bootstrap or completion callbacks were delivered more than once, most frequently on slower devices and older iOS versions.
- Section titles on the country selection and document selection screens are now exposed as headings to screen readers.
- The document capture instruction title is now exposed as a heading to screen readers.
- Increases the colour contrast of the next-step arrows and placeholder dots on the Motion capture screen so they meet the WCAG 2.1 AA 3:1 non-text contrast requirement
- The document capture scanning frame now renders a static border instead of the continuous shimmer animation when the system Reduce Motion setting is enabled (WCAG 2.2.2)

## 100.9.0

### Changed

- Improved NFC scan sheet progress reporting.

### Fixed

- Fixed an issue where, with multiple faces detection enabled, the head turn during Motion capture could stop working after another face briefly appeared in view, preventing the user from completing the capture
- Fixed an issue where the selfie camera could stay out of focus after repeatedly starting and leaving the Motion capture screen, which could cause the capture to become blurry and fail
- Fixed an issue where the NFC "Start scan" button could become permanently unresponsive after a failed scan attempt, requiring the user to restart the flow.
- Fixed missing icons on the Motion intro screen

## 100.8.0

### Added

- Added support for remote font loading for native and web modules

### Fixed

- Fixed an issue with face detection not resuming after restarting recording
- Fixed low contrast of back and exit buttons on capture screens
- Fixed an issue where the document capture frame showed a red border on the "Center document" feedback. The border is now consistent across all alignment feedback and aligned with the Android and Web SDKs
- Fixed truncated copy on the NFC scan sheet.
- Fixed an issue where cancelling the native iOS NFC scan sheet left the user on the intro screen instead of navigating to the error screen.
- Fixed a startup crash caused by a framework being missing from the released package

## 100.6.0

### Added

- Added support for Dynamic Text Sizing

## 100.5.0

### Added

- On Studio flows now honor the welcome screen configuration returned by the SDK Configuration API. When the welcome screen is disabled on Studio for a workflow, it is no longer shown at the start of the flow; otherwise the existing behavior is kept.
- Adapted the text (UI) components to support empty strings (in case overrides are empty). Main changes: list items

### Changed

- Added haptic feedback for capture stages in Face Authentication
- Modularise AnalyticsEvents into per-module framework targets
- Reduced the size of translations by approximately 90%
- Set explicit VoiceOver traversal order for content screens
- Localize the Play/Pause button on media containers
- Add animation container to VoiceOver
- Assign VoiceOver order for status screens

### Fixed

- Fixed an issue where the device could be rotated to landscape while a bottom sheet (e.g. the help dialog) was open. Bottom sheets are now locked to portrait orientation.
- Fixed an issue where the document-type subtitle was not updated when transitioning to back-side capture, causing the wrong subtitle to be shown after the first frame validation.
- Fixed an issue where "Keep Still" auto-capture feedback was shown alongside the manual capture button when navigating back from a document scan and then selecting a manual-only document type.

## 100.4.0

### Added

- Added the ability to detect and handle multiple faces during the Motion capture flow
- On Studio flows now honor the welcome screen configuration returned by the SDK Configuration API. When the welcome screen is disabled on Studio for a workflow, it is no longer shown at the start of the flow; otherwise the existing behavior is kept.
- Adapted the text (UI) components to support empty strings (in case overrides are empty). Main changes: list items

### Changed

- Fixed Motion freezing when another app has ongoing audio that can't be interrupted
- Add support for customisation of fonts, more specifically: local custom fonts support in both native and web modules
- Reduced the size of translations by approximately 90%

### Fixed

- Attempted to fix rare Motion crash when completing a recording

## 100.3.0

### Changed

- Expose `buttonBorderRadius` and `selectionListItemBorderRadius` as public `Theme` dimension tokens via `BorderRadiusTokens`. This allows the customisation of the button border radius and selectable list items' border radius (used in the document selection and country selection screens)
- Reduced AnalyticsEvent framework binary size

## 100.2.0

### Added

- Implemented Live Selfie Authentication and Light Onboarding-Verify Liveness SDK features
- Added snapshot tests for passive liveness

### Changed

- Remove test assets from release bundle

## 100.1.0

### Added

- Added VoiceOver support for Motion
- Added support for biometric token storage and retrieval Studio tasks

### Changed

- Added snapshot tests for Motion
- Fixed button bottom padding for smaller devices
- Fixed the overlay in Motion incorrectly covering the face area on iPhone SE 1st gen
- Fixed issue with duplicate bundling of frameworks
- Improved primary button styling consistency between `light` and `dark` mode

### Fixed

- Fixed a crash when opening Motion on iPhone SE 1st gen
- Fix crash due to registering theme in DI late

## 100.0.0

### Changed

- Call `onError` callback when SDK Config request fails, instead of using defaults

### Fixed

- Fixed issue where screen flashes white between module transitions in `dark` mode
- Fixed issue where an optional NFC step could lead to a crash when the respective native module wasn't registered
- Fixed web module bootstrapping errors not being reported via `onError` callback
