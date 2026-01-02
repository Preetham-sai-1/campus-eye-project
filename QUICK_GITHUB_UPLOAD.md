# ⚡ Quick GitHub Upload - 5 Minutes

## 🎯 Fastest Way to Upload Your Code

### Step 1: Create GitHub Repository (2 min)

1. Go to **[github.com/new](https://github.com/new)**
2. Repository name: `campus-eye`
3. Description: "AI-powered campus monitoring dashboard"
4. Choose: **Public** ✅
5. **DO NOT** check "Initialize with README"
6. Click **"Create repository"**
7. **Copy the repository URL** (e.g., `https://github.com/yourusername/campus-eye.git`)

---

### Step 2: Upload Code (3 min)

#### Option A: Use the Helper Script (Easiest)
```powershell
cd C:\hub
.\upload_to_github.ps1
```

Follow the prompts - it will guide you through everything!

#### Option B: Manual Commands
```powershell
cd C:\hub

# Initialize Git
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: Campus Eye Dashboard"

# Connect to GitHub (replace with YOUR URL)
git remote add origin https://github.com/YOUR_USERNAME/campus-eye.git

# Push
git branch -M main
git push -u origin main
```

---

### Step 3: Authentication

When asked for credentials:
- **Username**: Your GitHub username
- **Password**: Use a **Personal Access Token** (not your password!)

**Get Token:**
1. Go to [github.com/settings/tokens](https://github.com/settings/tokens)
2. Click **"Generate new token (classic)"**
3. Name: "Campus Eye"
4. Check **"repo"** scope
5. Click **"Generate"**
6. **Copy the token** and use it as password

---

## ✅ Done!

Your code is now on GitHub! 🎉

**Next Steps:**
1. ✅ Share your GitHub repo link
2. ✅ Deploy to Railway: `.\deploy.ps1 -Platform railway`
3. ✅ Share your deployed app URL

---

## 🆘 Need Help?

See `GITHUB_SETUP.md` for detailed instructions.

