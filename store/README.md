# Publishing to the Microsoft Store

Dynamic Notch Island goes in as an **EXE app**: Partner Center links to the NSIS installer hosted on a GitHub
release. MSIX is not used: a packaged exe in `WindowsApps` can't be run by path, which the coding agent hooks need,
and autostart and the updater would need rewriting.

| File | What it is |
|---|---|
| `listing.md` | Every Partner Center field: listing text, package, age ratings, certification notes |
| `cowork-prompt.md` | Prompt for Claude Cowork to fill the submission in Partner Center |
| `images/` | 8 screenshots (1920×1080), box art (1080×1080), poster (720×1080) |
| `make-images.ps1` | Rebuilds `images/` from `docs/screenshots/` |
| `../src-tauri/tauri.microsoftstore.conf.json` | Store build: WebView2 offline installer inside (the Store needs an offline installer) |
| `../docs/privacy.html` | Privacy policy, live at https://shafat21.github.io/DynamicNotch/privacy.html once pushed |

## 1. Accounts (once)

- Microsoft Store developer account, individual: https://storedeveloper.microsoft.com (no fee; ID + selfie check).
- **Code signing certificate.** The Store rejects EXE installers that aren't signed with a certificate from a CA in
  Microsoft's Trusted Root Program. The installer and the app exe both need it. Options:
  - Certum Open Source Code Signing (cheapest for an open-source individual; cloud key via SimplySign)
  - Azure Artifact Signing (Trusted Signing), if your country is eligible for individual accounts
  - Any OV code signing certificate (SSL.com, Sectigo, DigiCert)

  Signing also ends the SmartScreen "unknown publisher" warning for GitHub downloads.

## 2. Turn on signing (once the certificate is installed)

With the certificate in your Windows certificate store (for Certum, SimplySign Desktop connected), get its thumbprint:

```powershell
Get-ChildItem Cert:\CurrentUser\My -CodeSigningCert | Select-Object Subject, Thumbprint
```

Add it to `src-tauri/tauri.microsoftstore.conf.json` under `bundle.windows`, with your CA's timestamp server:

```json
"certificateThumbprint": "<THUMBPRINT>",
"digestAlgorithm": "sha256",
"timestampUrl": "http://time.certum.pl"
```

Tauri then signs the app exe, the uninstaller and the installer during the build.

## 3. Build the Store installer

From the repo root, on a commit you've tagged and released (`v<VERSION>`):

```powershell
npx tauri build --config src-tauri/tauri.microsoftstore.conf.json
```

Output: `src-tauri\target\release\bundle\nsis\Dynamic Notch Island_<VERSION>_x64-setup.exe` (~140 MB with WebView2).
Check it's signed:

```powershell
Get-AuthenticodeSignature "src-tauri\target\release\bundle\nsis\Dynamic Notch Island_<VERSION>_x64-setup.exe"
```

Test a silent install the way the Store runs it: `& "<installer>" /S`. No window should appear, and the island should
appear afterwards.

## 4. Upload it next to the normal release

The regular release already has `Dynamic.Notch.Island_<VERSION>_x64-setup.exe`. Give the Store one its own name:

```powershell
$v = "<VERSION>"
Copy-Item "src-tauri\target\release\bundle\nsis\Dynamic Notch Island_${v}_x64-setup.exe" "Dynamic.Notch.Island_${v}_x64-store-setup.exe"
gh release upload "v$v" "Dynamic.Notch.Island_${v}_x64-store-setup.exe"
```

Package URL (the release must be published, not a draft):
`https://github.com/Shafat21/DynamicNotch/releases/download/v<VERSION>/Dynamic.Notch.Island_<VERSION>_x64-store-setup.exe`

## 5. Submit

Open Claude Cowork and paste the prompt in `cowork-prompt.md`, or fill Partner Center yourself from `listing.md`.
Cowork stops before the final submit; review the summary, then click **Submit for certification** yourself.
Certification usually takes a few business days.

## Updates

Each new Store version: build (step 3), upload under the new version (step 4), then in Partner Center create a new
submission and change only the package URL and "What's new". Never replace the file behind a URL already submitted.

The Store copy keeps the in-app updater (GitHub releases). Tauri's Store guide expects the installer to handle
updates itself; check Microsoft Store Policy 10.2 for the current rule on self-updating EXE apps before submitting.
