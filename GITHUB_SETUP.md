# 📤 How to Share Your Code on GitHub

This guide will help you upload your Campus Eye project to GitHub so you can deploy it and share it with others.

## 🚀 Quick Steps

### Step 1: Create a GitHub Account (if you don't have one)
1. Go to [github.com](https://github.com)
2. Sign up for a free account
3. Verify your email

### Step 2: Create a New Repository on GitHub
1. Go to [github.com/new](https://github.com/new)
2. Repository name: `campus-eye` (or your choice)
3. Description: "AI-powered campus monitoring dashboard"
4. Choose: **Public** (so you can share it) or **Private**
5. **DO NOT** check "Initialize with README" (we already have files)
6. Click **"Create repository"**

### Step 3: Copy the Repository URL
After creating, GitHub will show you a URL like:
```
https://github.com/yourusername/campus-eye.git
```
**Copy this URL** - you'll need it in the next step!

---

## 💻 Upload Your Code (Choose One Method)

### Method 1: Using Command Line (Recommended)

#### A. Initialize Git (if not already done)
```powershell
cd C:\hub
git init
```

#### B. Add All Files
```powershell
git add .
```

#### C. Create First Commit
```powershell
git commit -m "Initial commit: Campus Eye Dashboard"
```

#### D. Connect to GitHub
```powershell
# Replace YOUR_USERNAME and REPO_NAME with your actual values
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
```

#### E. Push to GitHub
```powershell
git branch -M main
git push -u origin main
```

You'll be asked for your GitHub username and password (or token).

---

### Method 2: Using GitHub Desktop (Easier for Beginners)

1. Download [GitHub Desktop](https://desktop.github.com/)
2. Install and sign in with your GitHub account
3. Click **"File" → "Add Local Repository"**
4. Browse to `C:\hub`
5. Click **"Publish repository"**
6. Choose your GitHub account and repository name
7. Click **"Publish"**

---

### Method 3: Using VS Code (If you use VS Code)

1. Open VS Code in `C:\hub`
2. Click the **Source Control** icon (left sidebar)
3. Click **"Initialize Repository"**
4. Stage all files (click **+** next to "Changes")
5. Enter commit message: "Initial commit"
6. Click **"Commit"**
7. Click **"Publish Branch"**
8. Choose GitHub and create repository

---

## 🔐 Authentication (If Command Line Asks for Password)

GitHub no longer accepts passwords. You need a **Personal Access Token**:

1. Go to [github.com/settings/tokens](https://github.com/settings/tokens)
2. Click **"Generate new token (classic)"**
3. Name it: "Campus Eye Upload"
4. Select scopes: Check **"repo"** (full control)
5. Click **"Generate token"**
6. **Copy the token** (you won't see it again!)
7. Use this token as your password when pushing

---

## ✅ Verify Upload

1. Go to your repository on GitHub
2. You should see all your files
3. Check that `dashboard.py`, `Dockerfile`, `requirements.txt` are there

---

## 📝 What Gets Uploaded

✅ **Included:**
- All Python files
- HTML files
- Configuration files
- Documentation (MD files)
- Dockerfile
- Requirements.txt
- Model files (if small enough)

❌ **Excluded (via .gitignore):**
- `__pycache__/` folders
- `.venv/` virtual environments
- `*.log` files
- Temporary files
- Large video files (optional)

---

## 🎯 After Uploading

Once your code is on GitHub, you can:

1. **Deploy to Railway/Render:**
   - Go to railway.app or render.com
   - Connect your GitHub repo
   - Deploy automatically!

2. **Share with Team:**
   - Share the GitHub repository URL
   - Others can clone and run it

3. **Show to Judges:**
   - Share the GitHub link
   - Show your code and deployment

---

## 🆘 Troubleshooting

### "Repository not found"
- Check the repository URL is correct
- Make sure you have access to the repo

### "Authentication failed"
- Use a Personal Access Token instead of password
- Make sure token has "repo" scope

### "Large files error"
- GitHub has a 100MB file limit
- Large videos might need to be excluded
- Use Git LFS for large files if needed

### "Nothing to commit"
- Files might already be committed
- Check: `git status`

---

## 🚀 Quick Command Reference

```powershell
# Navigate to project
cd C:\hub

# Initialize (first time only)
git init

# Add all files
git add .

# Commit
git commit -m "Your message here"

# Connect to GitHub (first time only)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Push to GitHub
git push -u origin main

# For future updates
git add .
git commit -m "Update message"
git push
```

---

## 💡 Pro Tips

1. **Commit often** - Small commits are better than one big commit
2. **Write good commit messages** - Describe what changed
3. **Don't commit secrets** - Use `.env` files (already in .gitignore)
4. **Keep README updated** - Helps others understand your project

---

## 📚 Next Steps

After uploading to GitHub:
1. ✅ Deploy to Railway: `.\deploy.ps1 -Platform railway`
2. ✅ Share your GitHub repo link
3. ✅ Share your deployed app URL

**You're all set!** 🎉

