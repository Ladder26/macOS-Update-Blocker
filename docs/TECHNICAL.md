# Technical Details / 技术细节

## Overview / 概述

This document explains the technical implementation of macOS Update Blocker.

本文档解释了 macOS 更新禁用工具的技术实现。

---

## Methods Used / 使用的方法

### 1. System Preferences Modification / 系统偏好设置修改

**Location / 位置:**
- `/Library/Preferences/com.apple.SoftwareUpdate.plist`
- `/Library/Preferences/com.apple.commerce.plist`

**Keys Modified / 修改的键:**

| Key / 键 | Default / 默认值 | Modified To / 修改为 | Effect / 效果 |
|---------|----------------|-------------------|--------------|
| `AutomaticCheckEnabled` | `true` (1) | `false` (0) | Disable automatic update checking / 禁用自动更新检查 |
| `AutomaticDownload` | `true` (1) | `false` (0) | Disable automatic download / 禁用自动下载 |
| `AutomaticallyInstallMacOSUpdates` | `true` (1) | `false` (0) | Disable auto-install / 禁用自动安装 |
| `CriticalUpdateInstall` | `true` (1) | `false` (0) | Disable critical updates / 禁用关键更新 |
| `ConfigDataInstall` | `true` (1) | `false` (0) | Disable config data / 禁用配置数据 |
| `AutoUpdate` (Commerce) | `true` (1) | `false` (0) | Disable App Store auto-update / 禁用 App Store 自动更新 |

**Command Used / 使用的命令:**
```bash
defaults write /Library/Preferences/com.apple.SoftwareUpdate <key> -bool false
```

### 2. Hosts File Blocking / Hosts 文件阻止

**Location / 位置:**
- `/etc/hosts`

**Domains Blocked / 阻止的域名:**

```
127.0.0.1 swscan.apple.com          # Software update scanning
127.0.0.1 swcdn.apple.com           # Software update CDN
127.0.0.1 swdist.apple.com          # Software update distribution
127.0.0.1 swdownload.apple.com      # Software update download
127.0.0.1 updates-http.cdn-apple.com # Update HTTP CDN
127.0.0.1 updates.cdn-apple.com     # Update CDN
127.0.0.1 mesu.apple.com            # Mobile software update
127.0.0.1 gdmf.apple.com            # Software update management
127.0.0.1 xp.apple.com              # Experimental features
0.0.0.0 configuration.apple.com     # Configuration
```

**How It Works / 工作原理:**
When macOS tries to check for updates, it looks up these domain names. The hosts file redirects them to `127.0.0.1` (localhost), so the connection fails. This is why you see a "TLS error" - your Mac doesn't have Apple's TLS certificate.

当 macOS 尝试检查更新时，它会查找这些域名。hosts 文件将它们重定向到 `127.0.0.1`（本地主机），因此连接失败。这就是为什么您看到"TLS 错误" - 您的 Mac 没有 Apple 的 TLS 证书。

### 3. Cache Cleanup / 缓存清理

**Locations Cleaned / 清理的位置:**

| Location / 位置 | Contents / 内容 |
|----------------|----------------|
| `/Library/Updates/*` | Downloaded update packages / 下载的更新包 |
| `/var/db/softwareupdate/*` | Software update database / 软件更新数据库 |
| `~/Library/Caches/com.apple.SoftwareUpdate/*` | User update cache / 用户更新缓存 |
| `/System/Library/AssetsV2/com_apple_MobileAsset_MacSoftwareUpdate/*` | System update assets / 系统更新资源 |

**Why This Helps / 为什么这有帮助:**
Removing cached update files frees disk space and prevents partially downloaded updates from being installed.

移除缓存的更新文件可以释放磁盘空间，并防止部分下载的更新被安装。

### 4. Service Management / 服务管理

**Services Affected / 受影响的服务:**

| Service / 服务 | Identifier / 标识符 | Status / 状态 |
|---------------|-------------------|--------------|
| Software Update Daemon | `com.apple.softwareupdated` | Protected by SIP / 受 SIP 保护 |
| Mobile Software Update | `com.apple.mobile.softwareupdated` | Protected by SIP / 受 SIP 保护 |
| Download Service | `com.apple.softwareupdate_download_service` | Can be stopped / 可以停止 |
| Helper Daemon | `com.apple.suhelperd` | Can be stopped / 可以停止 |

**Note / 注意:**
Core services protected by System Integrity Protection (SIP) cannot be fully stopped. However, they respect the preference settings we've modified.

受系统完整性保护（SIP）保护的核心服务无法完全停止。但是，它们尊重我们修改的偏好设置。

---

## File Structure / 文件结构

```
macos-update-blocker/
├── scripts/
│   ├── disable-updates.sh      # Main disable script
│   │                            # - Modifies system preferences
│   │                            # - Blocks update servers
│   │                            # - Clears cache
│   │                            # - Removes notification badge
│   │
│   ├── restore-updates.sh      # Restore script
│   │                            # - Restores from backup if available
│   │                            # - Or restores to defaults
│   │                            # - Removes hosts blocking
│   │                            # - Restarts services
│   │
│   ├── check-status.sh         # Status checker
│   │                            # - Reads all preference keys
│   │                            # - Checks hosts file
│   │                            # - Verifies cache status
│   │
│   ├── remove-badge.sh         # Badge remover
│   │                            # - Clears notification preferences
│   │                            # - Restarts Dock
│   │
│   └── interactive-menu.sh     # User interface
│                                # - Provides menu-driven interface
│                                # - Calls other scripts
```

---

## Backup and Restore / 备份和恢复

### Backup Process / 备份过程

When you run `disable-updates.sh`, it creates a backup at:
运行 `disable-updates.sh` 时，它会在以下位置创建备份：

```
/tmp/macos-update-blocker-backup-<timestamp>/
├── hosts.backup              # Original hosts file
├── softwareupdate.plist      # SoftwareUpdate preferences
└── commerce.plist            # Commerce preferences
```

The backup path is saved to:
备份路径保存到：
```
/tmp/macos-update-blocker-last-backup
```

### Restore Process / 恢复过程

When you run `restore-updates.sh`, it:
运行 `restore-updates.sh` 时，它会：

1. **Tries to restore from backup** / **尝试从备份恢复**
   - Checks for the last backup location
   - Restores hosts file
   - Restores preference plists

2. **If no backup exists** / **如果没有备份**
   - Sets all preferences to `true` (enabled)
   - Removes hosts file blocking
   - Restarts update services

---

## Security Considerations / 安全考虑

### What This Tool Does NOT Modify / 此工具不修改的内容

✅ **Safe - Not Modified:**
- System kernel / 系统内核
- Boot configuration / 启动配置
- Hardware drivers / 硬件驱动
- Core system files / 核心系统文件
- User data / 用户数据

### What This Tool Modifies / 此工具修改的内容

⚠️ **Modified:**
- System preferences (user-modifiable) / 系统偏好设置（用户可修改）
- Hosts file (user-modifiable) / Hosts 文件（用户可修改）
- Temporary cache files / 临时缓存文件

---

## Compatibility / 兼容性

### Tested Systems / 测试系统

| macOS Version | Build | Status |
|--------------|-------|--------|
| macOS Tahoe 26.3.1 | 25D2128 | ✅ Fully tested / 完全测试 |

### Expected Compatibility / 预期兼容性

| macOS Version | Expected Status |
|--------------|-----------------|
| macOS Tahoe 26.x | ✅ Should work / 应该可以工作 |
| macOS Sequoia 15.x | ⚠️ Not tested / 未测试 |
| macOS Sonoma 14.x | ⚠️ Not tested / 未测试 |
| macOS Ventura 13.x | ⚠️ Not tested / 未测试 |
| macOS Monterey 12.x | ⚠️ Not tested / 未测试 |

---

## How to Verify It's Working / 如何验证它正在工作

### Method 1: Check System Settings / 方法1：检查系统设置

1. Open System Settings → General → Software Update
2. You should see a "TLS error" or "Unable to check for updates"
3. This confirms the hosts blocking is working

1. 打开系统设置 → 通用 → 软件更新
2. 您应该看到"TLS 错误"或"无法检查更新"
3. 这证实了 hosts 阻止正在工作

### Method 2: Run Status Check / 方法2：运行状态检查

```bash
./scripts/check-status.sh
```

Look for:
- All settings should show "Disabled"
- Hosts blocking should show "Active"
- Services should show "Stopped" or minimal activity

### Method 3: Check Files / 方法3：检查文件

```bash
# Check hosts file
grep "swscan.apple.com" /etc/hosts

# Check preferences
defaults read /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled
# Should return: 0
```

---

## Limitations / 限制

1. **System Integrity Protection (SIP)** / **系统完整性保护 (SIP)**
   - Some core services cannot be stopped
   - But they respect our preference settings

2. **Enterprise/Managed Macs** / **企业/管理 Mac**
   - May have additional restrictions
   - May override our settings

3. **macOS Upgrades** / **macOS 升级**
   - Major upgrades might reset some settings
   - Recommend re-running after major updates

4. **Notification Badge** / **通知红点**
   - Sometimes requires restart to fully clear
   - May reappear if system checks for updates

---

## Further Reading / 进一步阅读

- [Apple's Software Update documentation](https://support.apple.com/en-us/HT201541)
- [macOS hosts file documentation](https://support.apple.com/guide/mac-help/edit-the-hosts-file-mac-mh10340/mac)
- [System Integrity Protection](https://support.apple.com/en-us/HT204899)
