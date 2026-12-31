# Building Sonic Time Twisted for iOS (unsigned IPA)

Built by `.github/workflows/ios.yml` on a GitHub-hosted macOS runner. No Mac needed.

1. Create a GameMaker access key at https://gamemaker.io/account/access-keys (signed in to your GameMaker account).
2. In this repo on GitHub: Settings > Secrets and variables > Actions > New repository secret, name `GAMEMAKER_ACCESS_KEY`, paste the key.
3. Actions > "iOS (unsigned IPA)" > Run workflow (branch `ios-port`). The IPA is in the run's `SonicTimeTwisted-iOS` artifact.

The workflow fetches a licence with Igor, installs runtime 2024.14.3.260 (or the newest one), uses `--config=iOS`,
lets Igor generate the Xcode project, then builds it with `xcodebuild` without signing and zips `Payload/` into an IPA.
File sharing is switched on so the save folder shows in the Files app. Sideload with your usual signer.

iOS changes: new `iOS` config (`DEVICE_TYPE_SMARTPHONE | DEVICE_OS_IOS`), so it uses the same on-screen touch controls
as Android; screen/aspect scaling that was Android-only also applies to iOS; Android-only Java extension calls stay
Android-only. Non-commercial only (soundtrack CC BY-NC-SA 4.0).
