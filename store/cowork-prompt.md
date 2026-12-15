# Claude Cowork prompt: submit Dynamic Notch Island to the Microsoft Store

Before you start: finish steps 1–4 in `store/README.md`, so the signed installer is on GitHub and you know its URL.
Then give Cowork access to this repository folder, open Claude Cowork, and paste the prompt below.
Replace `<VERSION>` with the version you uploaded, for example `0.2.21`.

---

```
You are helping me publish my Windows desktop app "Dynamic Notch Island" to the Microsoft Store as an EXE app, using Partner Center in the browser.

Use these files in my DynamicNotch folder:
- store/listing.md: every field value, the package details, the age-rating answers and the notes for certification. Copy text exactly as written there.
- store/images/: the 8 screenshots (screenshot-01-home.png to screenshot-08-appearance.png, in that order), boxart-1080x1080.png and poster-720x1080.png.

The installer version is <VERSION>. The package URL is:
https://github.com/Shafat21/DynamicNotch/releases/download/v<VERSION>/Dynamic.Notch.Island_<VERSION>_x64-store-setup.exe

Rules:
- Open https://partner.microsoft.com/dashboard/apps-and-games/overview. If it asks me to sign in, stop and wait until I tell you I'm signed in. Never type passwords, codes or payment details.
- Before anything else, open the package URL in a new tab and confirm it starts a download (it must not be a 404). If it fails, stop and tell me.
- Never click "Submit for certification" / "Submit to the Store". When every section is complete, stop and show me a summary.
- If a field, option or limit doesn't match listing.md, don't guess: tell me what you see and ask.
- Save each page before moving to the next one.

Steps:
1. New product → "EXE or MSI app". Reserve the name "Dynamic Notch Island". If the name is taken, stop and ask me.
2. Start the submission.
3. Availability: Markets = all markets; Discoverability = available and discoverable in the Store; Pricing = Free. Save.
4. Properties: Category = Productivity. Privacy policy URL, website and support contact from listing.md. Fill system requirements from listing.md. Leave the other declarations at their defaults. Save.
5. Age ratings: fill the IARC questionnaire with the answers in listing.md (productivity / utility app; "No" to every content and interaction question). Use my Partner Center account email for the rating certificate. Show me the resulting rating.
6. Packages: add a package with the package URL above, Architecture x64, App type EXE, Installer parameters "/S", Language English (United States). Save.
7. Store listings: add English (United States). Fill Description, Short description, What's new, Product features (one per line, up to 12), Search terms (7), Copyright and trademark info, Additional license terms and Developed by from listing.md. Upload the 8 screenshots in order, with the captions from listing.md if there's a caption field. Upload boxart-1080x1080.png as the 1:1 box art and poster-720x1080.png as the 2:3 poster art. Save.
8. Submission options: paste the "Notes for certification" text from listing.md. Save.
9. Go back to the submission overview, check every section shows Complete, and give me a summary: each section, what you entered, and anything that showed a warning. Then wait for me.
```
