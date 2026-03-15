# GitHub Upload Guide / GitHub 上传指南

This guide will walk you through uploading this project to GitHub step by step.

本指南将逐步指导您将此项目上传到 GitHub。

---

## Prerequisites / 前提条件

Before you start, make sure you have: / 在开始之前，请确保您有：

1. A GitHub account / 一个 GitHub 账户
   - Sign up at https://github.com/signup if you don't have one
   - 如果没有，请在 https://github.com/signup 注册

2. Git installed on your Mac / 在您的 Mac 上安装了 Git
   - Run `git --version` to check
   - macOS usually comes with Git pre-installed

---

## Step 1: Create GitHub Repository / 步骤1：创建 GitHub 仓库

### 1.1 Login to GitHub / 登录 GitHub

1. Open https://github.com in your browser
2. Click "Sign in" and enter your credentials
3. 打开浏览器访问 https://github.com
4. 点击 "Sign in" 并输入您的凭据

### 1.2 Create New Repository / 创建新仓库

1. Click the **'+'** icon in the top-right corner
2. Select **'New repository'**
3. 点击右上角的 **'+'** 图标
4. 选择 **'New repository'**

### 1.3 Configure Repository / 配置仓库

Fill in the following information: / 填写以下信息：

| Field / 字段 | Value / 值 |
|-------------|-----------|
| **Repository name** / 仓库名称 | `macOS-Update-Blocker` |
| **Description** / 描述 | `Completely disable macOS automatic updates for macOS Tahoe 26.3.1+` |
| **Visibility** / 可见性 | Select **Public** (recommended) or **Private** |
| **Initialize this repository with** / 初始化选项 | ❌ **UNCHECK ALL** - Do NOT check any boxes |

**IMPORTANT / 重要:**
- Do NOT check "Add a README file"
- Do NOT check "Add .gitignore"
- Do NOT check "Choose a license"
- We already have these files locally!

### 1.4 Create Repository / 创建仓库

Click the green **"Create repository"** button.

---

## Step 2: Connect and Push / 步骤2：连接并推送

After creating the repository, GitHub will show you a page with instructions. Look for the section **"…or push an existing repository from the command line"**

创建仓库后，GitHub 会显示一个带有说明的页面。查找 **"…or push an existing repository from the command line"** 部分。

### 2.1 Open Terminal / 打开终端

Open Terminal on your Mac and navigate to the project: / 在 Mac 上打开终端并导航到项目：

```bash
cd "/Users/apple/algorithm learning/macos-update-blocker"
```

### 2.2 Configure Git (if first time) / 配置 Git（如果是首次）

If you haven't configured Git before, run: / 如果您之前没有配置过 Git，请运行：

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Replace with your actual name and email. / 替换为您的实际姓名和邮箱。

### 2.3 Connect to GitHub / 连接到 GitHub

Run these commands one by one: / 逐个运行以下命令：

```bash
# Rename the default branch to 'main'（如果需要）
git branch -M main

# Add the GitHub repository as remote
# 添加 GitHub 仓库作为远程
# REPLACE 'yourusername' with your actual GitHub username!
# 将 'yourusername' 替换为您的实际 GitHub 用户名！
git remote add origin https://github.com/yourusername/macOS-Update-Blocker.git

# Push your code to GitHub
# 推送代码到 GitHub
git push -u origin main
```

### 2.4 Enter Credentials / 输入凭据

If prompted, enter your GitHub: / 如果提示，输入您的 GitHub：
- Username / 用户名
- Password / 密码 (or Personal Access Token / 或个人访问令牌)

**Note:** If you have 2FA enabled, use a Personal Access Token instead of password.
如果您启用了双因素认证，请使用个人访问令牌代替密码。

---

## Step 3: Verify Upload / 步骤3：验证上传

### 3.1 Check GitHub / 检查 GitHub

1. Go back to your browser / 回到浏览器
2. Refresh the GitHub repository page / 刷新 GitHub 仓库页面
3. You should see all your files listed / 您应该看到所有文件都已列出

### 3.2 Verify Files / 验证文件

Make sure these files are present: / 确保以下文件存在：

```
✓ README.md
✓ LICENSE
✓ CHANGELOG.md
✓ .gitignore
✓ scripts/
  ✓ disable-updates.sh
  ✓ restore-updates.sh
  ✓ check-status.sh
  ✓ remove-badge.sh
  ✓ interactive-menu.sh
✓ docs/
  ✓ FAQ.md
  ✓ TECHNICAL.md
  ✓ DISCLAIMER.md
  ✓ USAGE.md
```

### 3.3 Check README Display / 检查 README 显示

Scroll down on the GitHub page - you should see your README.md content displayed beautifully!

在 GitHub 页面向下滚动 - 您应该能看到您的 README.md 内容被精美地显示出来！

---

## Optional: Enhance Your Repository / 可选：增强您的仓库

### Add Topics / 添加主题

1. On GitHub, click the gear icon next to "About"
2. Add topics like: `macos`, `updates`, `blocker`, `tahoe`, `system-preferences`
3. 在 GitHub 上，点击 "About" 旁边的齿轮图标
4. 添加主题如：`macos`, `updates`, `blocker`, `tahoe`, `system-preferences`

### Add Social Preview / 添加社交预览

1. Go to Settings → Social preview
2. Upload an image (1280×640px recommended)
3. 前往 Settings → Social preview
4. 上传图片（建议 1280×640px）

### Enable GitHub Pages (Optional) / 启用 GitHub 页面（可选）

If you want a website for your project: / 如果您想要为项目建立一个网站：

1. Go to Settings → Pages
2. Select branch: main
3. Select folder: / (root)
4. Click Save
5. 前往 Settings → Pages
6. 选择分支：main
7. 选择文件夹：/ (root)
8. 点击 Save

---

## Troubleshooting / 故障排除

### Issue: "Permission denied" / 问题："权限被拒绝"

**Solution:** / **解决方案：**
```bash
# Check if remote is set correctly
git remote -v

# If wrong, remove and re-add
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/macOS-Update-Blocker.git
```

### Issue: "Authentication failed" / 问题："认证失败"

**Solution:** / **解决方案：**
- Use Personal Access Token instead of password
- Go to GitHub → Settings → Developer settings → Personal access tokens
- Create a token with "repo" permissions
- Use the token as password

### Issue: "Could not resolve host" / 问题："无法解析主机"

**Solution:** / **解决方案：**
- Check your internet connection
- Try: `git config --global --unset http.proxy`

### Issue: "Updates were rejected" / 问题："更新被拒绝"

**Solution:** / **解决方案：**
```bash
# If GitHub has files that local doesn't have
git pull origin main --allow-unrelated-histories
git push origin main
```

---

## Quick Reference / 快速参考

### Common Git Commands / 常用 Git 命令

```bash
# Check status
git status

# Add new files
git add filename

# Commit changes
git commit -m "Description of changes"

# Push to GitHub
git push origin main

# Pull latest changes
git pull origin main

# View commit history
git log --oneline
```

---

## Next Steps / 下一步

After uploading: / 上传后：

1. ✅ Share the repository link with others
   与他人分享仓库链接

2. ✅ Create a release (GitHub → Releases → Create a new release)
   创建发布版本

3. ✅ Add issues if you find bugs
   如果发现 bug，添加 issue

4. ✅ Update CHANGELOG.md when making changes
   进行更改时更新 CHANGELOG.md

---

**Congratulations! / 恭喜！** Your project is now on GitHub! 🎉

您的项目现在已在 GitHub 上！🎉
