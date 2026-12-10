# Chat Backup / Continuity Handoff

Generated: 2026-12-10

This file is a continuity backup of the important project context from previous ChatGPT conversations. It is intended to help another assistant, including Claude, continue the work without restarting from zero.

## SR-2 — Saints Row 2 RP / OpenSpy

Repository: https://github.com/mk47brutal/SR-2

Local inspection workspace:
C:\Users\gunfa\Desktop\SR2-RP-Inspection

Current status:
- The repository is being used as the source of truth for the SR-2 inspection/modding work.
- Git and GitHub CLI were installed/verified through a Windows BAT workflow.
- GitHub authentication and synchronization were verified.
- The user created an OpenSpy account.
- The user created an online game and played for a while.
- The user reached the attachment limit, so files should preferably be inspected directly from GitHub rather than repeatedly uploaded.
- MPStorage.mpdt_pc was uploaded/committed to the repository.
- Important file:
  MPStorage.mpdt_pc
- GitHub file:
  https://github.com/mk47brutal/SR-2/blob/main/MPStorage.mpdt_pc

Recent workflow:
- User requested a BAT script to synchronize the SR-2 RP inspection workspace with GitHub.
- The BAT script checked Git, GitHub CLI, authentication, and the local repository.
- User then asked to inspect the backup/repository.

Important continuation rule:
- Inspect the current GitHub repository before making assumptions based on older chat notes.
- Prefer GitHub files over asking the user for another upload.
- Preserve existing files and functionality unless a change is explicitly requested.

## Vexrin / Fetchly

Current repository:
https://github.com/mk47brutal/Vexrin

Original repository:
mk47brutal/Fetchly

Purpose:
- Windows download manager.
- .NET desktop application.
- User wants distinctive branding and a professional download-manager experience without cliché IDM-style wording.

App path:
src/DownloadManager.App

Important historical file:
src/DownloadManager.App/IntelligenceWindow.xaml.cs

Historical issues:
- Argument 1 cannot convert from double to long.
- LicenseService.EnsureCanDownload() generated a Windows-only CA1416 warning in DownloadManagerService.cs around line 117.

License system:
- Signed license keys and sealed trial records were added in Core.
- License gating exists around downloads, including manager/main-window/extension paths.
- License window and header button were added.
- A license issuance tool exists.
- A lifetime key for a friend was generated but rejected by the app as "invalid license key."
- The rejected payload still showed product "Fetchly" and customer "Friend" even though the current branding is Vexrin.
- Future debugging should inspect the current Vexrin license implementation, signing/verification logic, product-name expectations, and encoding before generating another key.

Trial/reward idea:
- Website trial concept: 49-day trial.
- A reward/streak system was proposed to increase available days.
- User wanted the streak to also exist inside the app.
- Website streak/buttons previously had functionality problems.

Extension:
- Goal: browser extension integration with Edge/other browsers.
- Automatic connection/pinning was desired where technically possible.
- Extension previously required manual setup.
- Installation folder previously referenced:
  C:\Program Files\Fetchly\extension
- Previous errors:
  "Value 'key' is missing or invalid"
  "Could not load javascript 'content.js'"
- Extension did not reliably detect all downloads.
- GoFile .rar URLs were an example where the server returned a webpage/link instead of a straightforward file response.
- User wants intelligent link detection/fetching, not simply copying URLs.
- First-run animated tutorial idea: open extension folder/window and animate squares around the extension area.

Extension architecture concerns:
- extension -> native host -> app -> download pipeline
- interception
- redirects
- cookies/referrer
- filenames
- pause/resume
- retries
- duplicate handling
- IPC failures
- browser extension IDs/origins
- native host identifier consistency
- packaging/release integration

Website:
- GitHub Pages site was previously used.
- Pages deployment had failed when Actions was not configured for Pages.
- Desired style: dark purple, clean, distinctive, inspired by professional download-manager sites.
- Do not accidentally apply website changes to the desktop app.
- User wants an app-matching purple logo, functional sidebar/Queue buttons, and clickable cards.
- UI preference: Linear/Stripe/Notion-like, clean hierarchy, spacing and typography; avoid generic AI gradients/effects.

Releases:
- User reviewed/worked through 0.6, 0.7, 0.8 and 0.9.
- Extension fixes were important around 0.9.

## ReelPlay / ReelsPlayer Legacy Android 6

Repository:
https://github.com/mk47brutal/ReelsPlayer

Goal:
- Reels-only legacy Android build.
- Android 5/6 where possible.
- Single old-phone/sideload use case.
- Remove Music, Photos, Documents, library extras/widgets.
- Keep swipe feed, autoplay, pause/play, seek, fullscreen and local MediaStore videos.

Device:
- Amazon Jem
- Android 6.0.1 / API 23
- Custom CyanogenMod
- armv7l
- omap4
- Kernel 3.0.101+
- WebView com.android.webview 51.0.2704.106
- OpenGL ES value 131072
- Network ADB successfully connected to 192.168.1.9:5555
- 192.168.1.14:5555 later timed out

Package:
com.reelplay.reelslegacy

Playback history:
- Early APKs showed black screen, then grey screen, then flashing.
- Old OMX/color-format problems were observed, including 0x7f000789.
- SurfaceView/gralloc/omap4470 warnings appeared.
- MediaCodec was suspected.
- IJKPlayer/FFmpeg was introduced.
- IJKPlayer version observed: k0.8.8
- FFmpeg: ff3.4--ijk0.8.7--20180103--001
- mediacodec=0
- opensles=0
- framedrop=1
- Sample media parsed as H.264 176x144 yuv420p + AAC.
- App could start successfully, but rendering/playback remained problematic.
- ADB diagnostics used included dumpsys activity/package and filtered logcat.

APK/release history:
- reels-legacy-v0.1.0 released.
- 0.1.1 and 0.1.2 manually installed.
- 0.1.4 installation succeeded after connecting to 192.168.1.9:5555.
- Typical workflow:
  adb connect <phone_ip>:5555
  adb install -r "<APK path>"

Build history:
- Tauri Android build was also attempted:
  npx tauri android build --apk --target aarch64
- NDK 27.2.12479018
- Vite 6.4.6
- Earlier docs-ui.js parse errors occurred.
- User prefers GitHub Actions/releases for builds.

Design:
- Linear/Stripe/Notion-like.
- Avoid AI-looking gradients/effects.
- Preserve docs-reader functionality when changing unrelated UI.

## VoxRust

Repository:
https://github.com/mk47brutal/voxrust

Concept:
- Rust desktop voice changer.
- Virtual microphone.
- Clean professional desktop UI.
- Same preference for Linear/Stripe/Notion-inspired design and avoiding AI-slop effects.

## General workflow/preferences

- User frequently wants Windows BAT scripts for repeatable operations.
- User prefers GitHub as the source of truth for code/file inspection.
- User often asks to inspect, build, fix, release, then verify.
- Prefer current repository state over stale conversation assumptions.
- Do not change unrelated features.
- For website changes, do not modify the desktop app.
- For app fixes, preserve existing functionality unless explicitly asked to change it.
- User prefers distinctive, clean, professional UI.
- Avoid cliché marketing language and generic AI-generated visual patterns.
- GitHub PR/release workflows are preferred.

## Claude handoff

This repository file is intended as a persistent backup so Claude can read the project history/context from GitHub.

When continuing:
1. Read this file first.
2. Inspect the current repository state.
3. Treat current code/files as authoritative when they differ from historical notes.
4. Do not request large re-uploads when the required file is already in the repository.
5. Never transfer passwords, PATs, API keys, signing secrets, or other credentials into this backup.
