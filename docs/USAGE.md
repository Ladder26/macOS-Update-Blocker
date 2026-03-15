# Usage Guide / 使用指南

## Table of Contents / 目录

1. [Quick Start / 快速开始](#quick-start)
2. [Interactive Mode / 交互模式](#interactive-mode)
3. [Command Line Mode / 命令行模式](#command-line-mode)
4. [Step-by-Step Guide / 分步指南](#step-by-step-guide)
5. [Verification / 验证](#verification)
6. [Troubleshooting / 故障排除](#troubleshooting)

---

## <a name="quick-start"></a>Quick Start / 快速开始

### Prerequisites / 前提条件

- macOS Tahoe 26.3.1 or later
- Administrator privileges (sudo access)
- Terminal access

### Installation / 安装

```bash
# Clone the repository / 克隆仓库
git clone https://github.com/yourusername/macos-update-blocker.git

# Navigate to the directory / 进入目录
cd macos-update-blocker

# Make scripts executable / 设置脚本可执行
chmod +x scripts/*.sh
```

### Quick Disable / 快速禁用

```bash
# Interactive mode (recommended) / 交互模式（推荐）
./scripts/interactive-menu.sh

# Or command line / 或命令行
sudo ./scripts/disable-updates.sh
```

---

## <a name="interactive-mode"></a>Interactive Mode / 交互模式

The interactive menu provides a user-friendly interface for managing macOS updates.

交互式菜单提供用户友好的界面来管理 macOS 更新。

### Starting the Menu / 启动菜单

```bash
./scripts/interactive-menu.sh
```

### Menu Options / 菜单选项

```
╔════════════════════════════════════════════════════════════╗
║  macOS Update Blocker / macOS 更新禁用工具                 ║
╚════════════════════════════════════════════════════════════╝

Please select an option / 请选择一个选项:

  1. Disable macOS Updates / 禁用 macOS 更新
  2. Restore macOS Updates / 恢复 macOS 更新
  3. Check Current Status / 检查当前状态
  4. Remove Notification Badge / 移除通知红点

  5. View Documentation / 查看文档
  6. About / 关于

  0. Exit / 退出
```

### Option 1: Disable Updates / 选项1：禁用更新

1. Select option `1`
2. Read the warning
3. Type `yes` to confirm
4. Wait for the process to complete
5. Review the verification output

### Option 2: Restore Updates / 选项2：恢复更新

1. Select option `2`
2. Read the warning
3. Type `yes` to confirm
4. The script will restore from backup if available
5. Otherwise, it will restore to default settings

### Option 3: Check Status / 选项3：检查状态

1. Select option `3`
2. Review the current status of all settings
3. Green checkmarks indicate disabled settings
4. Red X marks indicate enabled settings

### Option 4: Remove Badge / 选项4：移除红点

1. Select option `4`
2. The script will attempt to remove the notification badge
3. You may need to restart your Mac if it persists

---

## <a name="command-line-mode"></a>Command Line Mode / 命令行模式

For advanced users who prefer command-line operation.

适合喜欢命令行操作的高级用户。

### Disable Updates / 禁用更新

```bash
sudo ./scripts/disable-updates.sh
```

**What it does / 它的作用:**
1. Creates a backup of current settings
2. Disables automatic update checking
3. Disables automatic update downloading
4. Disables automatic update installation
5. Blocks Apple update servers via hosts file
6. Clears update cache
7. Removes notification badge

**Output example / 输出示例:**
```
========================================
🚫 macOS Update Blocker / macOS 更新禁用工具
========================================

ℹ Creating backup of current settings...
✓ Backup created at: /tmp/macos-update-blocker-backup-20260315-123456

ℹ Disabling automatic update checks...
✓ Automatic updates disabled / 自动更新已禁用

ℹ Blocking Apple update servers...
✓ Update servers blocked / 更新服务器已阻止

ℹ Clearing update cache...
✓ Update cache cleared / 更新缓存已清除

✓ macOS updates have been completely disabled!
```

### Restore Updates / 恢复更新

```bash
sudo ./scripts/restore-updates.sh
```

**What it does / 它的作用:**
1. Attempts to restore from backup if available
2. If no backup, restores to macOS defaults
3. Removes hosts file blocking
4. Restarts update services

### Check Status / 检查状态

```bash
./scripts/check-status.sh
```

**No sudo required / 不需要 sudo**

**Output example / 输出示例:**
```
========================================
📊 macOS Update Status / macOS 更新状态
========================================

System Information / 系统信息:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  macOS Version: 26.3.1
  Build Version: 25D2128

Update Settings / 更新设置:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Automatic Check / 自动检查              ✓ Disabled / 已禁用
  Automatic Download / 自动下载           ✓ Disabled / 已禁用
  Auto Install macOS / 自动安装 macOS     ✓ Disabled / 已禁用
  Critical Updates / 关键更新             ✓ Disabled / 已禁用
  Config Data Install / 配置数据安装      ✓ Disabled / 已禁用
  App Store Auto Update / App Store 自动更新  ✓ Disabled / 已禁用
  Hosts Blocking / Hosts 阻止             ✓ Active / 已启用
  Update Cache / 更新缓存                 ✓ Cleared / 已清空
```

### Remove Badge / 移除红点

```bash
./scripts/remove-badge.sh
```

**What it does / 它的作用:**
- Clears notification preferences
- Resets badge count
- Restarts Dock
- Performs additional cleanup

---

## <a name="step-by-step-guide"></a>Step-by-Step Guide / 分步指南

### First Time Use / 首次使用

#### Step 1: Backup Your System / 步骤1：备份您的系统

Before making any changes, ensure you have:
- Time Machine backup
- Or at least backup of important files

#### Step 2: Download and Prepare / 步骤2：下载和准备

```bash
git clone https://github.com/yourusername/macos-update-blocker.git
cd macos-update-blocker
chmod +x scripts/*.sh
```

#### Step 3: Check Current Status / 步骤3：检查当前状态

```bash
./scripts/check-status.sh
```

This shows you the baseline before making changes.

#### Step 4: Disable Updates / 步骤4：禁用更新

```bash
sudo ./scripts/disable-updates.sh
```

Enter your password when prompted.

Type `yes` to confirm.

#### Step 5: Verify / 步骤5：验证

```bash
./scripts/check-status.sh
```

All items should show as disabled.

#### Step 6: Test / 步骤6：测试

1. Open System Settings → General → Software Update
2. You should see a "TLS error" or "Unable to check"
3. This confirms it's working

---

### Restoring Updates / 恢复更新

#### When to Restore / 何时恢复

You might want to restore updates when:
- A critical security update is released
- You want to upgrade to a new macOS version
- You're troubleshooting system issues

#### How to Restore / 如何恢复

```bash
sudo ./scripts/restore-updates.sh
```

The script will:
1. Try to restore from the automatic backup
2. If backup not found, restore to macOS defaults
3. Remove hosts blocking
4. Restart services

#### After Restoring / 恢复后

1. Open System Settings → General → Software Update
2. Click "Check for Updates"
3. Verify updates are working

---

## <a name="verification"></a>Verification / 验证

### How to Verify It's Working / 如何验证它正在工作

#### Method 1: Software Update Check / 方法1：软件更新检查

1. Open System Settings
2. Go to General → Software Update
3. You should see:
   - "TLS error" or
   - "Unable to check for updates" or
   - "Security connection failed"

This is expected and confirms blocking is active.

#### Method 2: Status Script / 方法2：状态脚本

```bash
./scripts/check-status.sh
```

Look for:
- All settings: ✓ Disabled
- Hosts blocking: ✓ Active
- Overall: "macOS Updates are COMPLETELY DISABLED"

#### Method 3: Manual Verification / 方法3：手动验证

```bash
# Check preferences
defaults read /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled
# Should return: 0

# Check hosts
grep "swscan.apple.com" /etc/hosts
# Should show the blocked domain
```

---

## <a name="troubleshooting"></a>Troubleshooting / 故障排除

### Issue: Script requires password / 问题：脚本需要密码

**Solution:**
The script needs administrator privileges. Use `sudo`:
```bash
sudo ./scripts/disable-updates.sh
```

### Issue: "Operation not permitted" / 问题："不允许操作"

**Cause:** System Integrity Protection (SIP) or file permissions

**Solution:**
1. Ensure you're using `sudo`
2. Some operations are protected by SIP (this is normal)
3. The tool works within SIP limitations

### Issue: Red badge still appears / 问题：红点仍然出现

**Solutions:**
1. Run the badge removal script again:
   ```bash
   ./scripts/remove-badge.sh
   ```
2. Restart your Mac
3. Log out and log back in

### Issue: Updates still showing / 问题：更新仍然显示

**Check:**
1. Run status check to see what's enabled
2. Verify hosts file has the blocking entries
3. Check if you're on a managed/enterprise Mac with enforced policies

### Issue: Can't restore from backup / 问题：无法从备份恢复

**Solution:**
The restore script will fall back to default settings if backup is not found. This is normal and safe.

### Issue: Script doesn't run / 问题：脚本无法运行

**Check:**
```bash
# Verify scripts are executable
ls -la scripts/*.sh

# If not executable, make them executable
chmod +x scripts/*.sh
```

---

## Tips / 提示

### Regular Checks / 定期检查

Even with updates disabled, periodically check for security updates manually:
1. Restore updates temporarily
2. Check for security updates
3. Install if critical
4. Re-disable updates

### Keep Backup / 保持备份

The tool creates automatic backups, but consider:
- Using Time Machine regularly
- Keeping manual backups of important data

### Documentation / 文档

If you encounter issues:
1. Check FAQ.md
2. Check TECHNICAL.md
3. Open an issue on GitHub

---

**Last Updated / 最后更新:** 2026-03-15  
**Version / 版本:** 1.0.0
