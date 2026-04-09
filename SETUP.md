# Life Tracker — Automatic Deployment Setup

Do this **once** and you'll never upload a zip again.
After setup, every update goes live automatically in ~30 seconds.

---

## What you need

- A free **GitHub** account → https://github.com
- **Terminal** (already on your Mac — press `Cmd+Space`, type Terminal)

---

## Step 1 — Create a free GitHub account (skip if you have one)

Go to **https://github.com** and sign up. Verify your email.

---

## Step 2 — Create a Personal Access Token

GitHub needs a token (instead of your password) for command-line access.

1. Go to **https://github.com/settings/tokens/new**
2. Note: `Life Tracker`
3. Expiration: **No expiration**
4. Check the **repo** checkbox
5. Scroll down → **Generate token**
6. **Copy the token and save it somewhere safe** (you won't see it again)

---

## Step 3 — Run the setup script

Open **Terminal** and run:

```bash
bash ~/Habits/habit-tracker-pwa/setup.sh
```

> If your Habits folder is somewhere else, drag the `setup.sh` file onto Terminal after typing `bash ` (with a space).

The script will:
- Initialize git
- Ask you to create a GitHub repo and paste the URL
- Push everything to GitHub
- Tell you your live app URL

---

## Step 4 — Enable GitHub Pages

After the script runs:

1. Go to your GitHub repo → **Settings** → **Pages**
2. Under **Source**, select **GitHub Actions**
3. Click **Save**

Your app goes live in ~60 seconds at:
**`https://YOUR-USERNAME.github.io/life-tracker`**

---

## Step 5 — Install on your phone

Open the live URL in **Safari** (iPhone) or **Chrome** (Android):

- **iPhone**: tap Share → Add to Home Screen
- **Android**: tap the browser menu → Install app

---

## ✅ How to deploy future updates

After the one-time setup above, just open Terminal and run:

```bash
bash ~/Habits/habit-tracker-pwa/deploy.sh
```

That's it. Your app updates in ~30 seconds.

---

## Troubleshooting

**"Permission denied" running setup.sh or deploy.sh**
```bash
chmod +x ~/Habits/habit-tracker-pwa/setup.sh
chmod +x ~/Habits/habit-tracker-pwa/deploy.sh
```

**"Authentication failed" when pushing**
Use your Personal Access Token as the password (not your GitHub password).

**App not updating on phone**
Wait 60 seconds, then close the app fully and reopen it.
If still not updated, in Safari go to Settings → Safari → Clear History and Website Data.
