# Disclaimer, data and privacy

[简体中文](disclaimer.md) | English

## Beta notes

- This is an early public beta. Features and UI are still changing quickly, and upgrades may include breaking changes.
- So far it has mainly been tested on one Android 14 phone. Other Android versions and other phones may hit problems we have not seen yet; [reports are welcome](../.github/CONTRIBUTING.md#reporting-issues).
- Mika operates third-party apps and websites on your behalf. Please read the disclaimer below first.

## Disclaimer

- Operating third-party apps and websites through automation may violate their terms of service and carries a risk of restricted features or account bans. Use your own judgment, at your own risk.
- You are responsible for actions you approve (and for actions Mika takes on your behalf in Autonomous mode). For anything important, use Ask mode and check the results (see [Ask and Autonomous](modes.en.md)).
- This is beta software, provided "as is", without warranty of any kind (see [LICENSE](../LICENSE)).

## Data and privacy

- **There is no Mika server.** What you say, screen contents and screenshots go only to the model provider you configure.
- API keys, memories and your user profile are encrypted with the Android Keystore and stored on the phone. Conversations, run records and token usage stay on the device.
- By default, update checks and downloads contact GitHub and the "Update mirrors" listed under About (a few common GitHub download mirrors are preset; you can edit the list, or turn mirrors off to use GitHub only). Packages are still checked by package name, version and signing certificate before install.
- The built-in browser visits only the sites you send it to; the sandbox is online by default, and you can turn it off in Settings.

## License and third-party components

Mika is released under the [Apache License 2.0](../LICENSE); see [NOTICE](../NOTICE) for the copyright notice.

Third-party components keep their own licenses; see [THIRD_PARTY_NOTICES.md](../licenses/THIRD_PARTY_NOTICES.md). In particular, the APK contains standalone executables `libproot.so` and `libproot_loader.so` built from PRoot (GPL-2.0-or-later, statically linked with talloc, LGPL-3.0-or-later); Mika only runs them as child processes. Source locations and checksums are in [`tools/sandbox/sources.lock`](../tools/sandbox/sources.lock), patches are in `tools/sandbox/patches/`, and they can be rebuilt with `tools/sandbox/build-native.sh`. The sandbox runtime (a minimal Alpine Linux 3.22 root filesystem and packages) ships with the APK, and the matching source packages are attached to each release; see [`tools/sandbox/README.md`](../tools/sandbox/README.md) for how.

## Additional Commercial & Third-Party Component Notices

- **Google ML Kit Text Recognition SDK**: The APK bundles `com.google.mlkit:text-recognition` and `text-recognition-chinese` (16.0.1), governed by the proprietary [Google ML Kit Terms of Service](https://developers.google.com/ml-kit/terms). Recognition runs on-device, but the SDK collects usage/performance telemetry as described in Google's Android data disclosure; disclose this in your privacy policy for commercial releases.
- **SenseVoice Small Offline Voice Pack**: The optional `sensevoice-small-int8` pack is licensed under `FunASR Model License 1.1`, which includes "for reference and learning purposes only" and unilateral revision language. For commercial distribution, evaluate compliance or prefer `Dolphin Base` (Apache-2.0) or `Whisper` (MIT).
- **WeChat Channel (`WechatApi`)**: This optional integration connects to an unofficial third-party endpoint (`ilinkai.weixin.qq.com`) and carries platform ToS and account-restriction risks.
- **GPL/LGPL Sandbox Corresponding Source**: Because the local Linux sandbox is retained, every public/commercial release must publish `gravy-<version>-gpl-sources.tar.gz` using `tools/sandbox/build-gpl-sources.sh` or `.github/workflows/gpl-sources.yml`.
