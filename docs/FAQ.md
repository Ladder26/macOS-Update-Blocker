# FAQ / 常见问题

## General Questions / 一般问题

### Q1: Is this tool safe to use? / 这个工具使用安全吗？

**English:**
Yes, this tool only modifies system preferences and hosts file. It doesn't modify system core files, drivers, or startup configurations. However, disabling updates may pose security risks as you won't receive security patches automatically.

**中文：**
是的，这个工具只修改系统偏好设置和 hosts 文件。它不修改系统核心文件、驱动程序或启动配置。但是，禁用更新可能会带来安全风险，因为您不会自动收到安全补丁。

### Q2: Will this affect my normal use of macOS? / 这会影响我正常使用 macOS 吗？

**English:**
No. This tool only affects macOS system updates. Your daily usage including:
- Web browsing
- App Store apps (downloading and updating)
- iCloud services
- iMessage and FaceTime
- File management
- All other applications

will continue to work normally.

**中文：**
不会。这个工具只影响 macOS 系统更新。您的日常使用包括：
- 网页浏览
- App Store 应用（下载和更新）
- iCloud 服务
- iMessage 和 FaceTime
- 文件管理
- 所有其他应用程序

都将继续正常工作。

### Q3: Can I restore updates later? / 我以后可以恢复更新吗？

**English:**
Yes! We provide a complete restore script (`restore-updates.sh`). You can run it anytime to restore macOS automatic updates.

**中文：**
可以！我们提供了完整的恢复脚本（`restore-updates.sh`）。您可以随时运行它来恢复 macOS 自动更新。

### Q4: Which macOS versions are supported? / 支持哪些 macOS 版本？

**English:**
This tool is specifically tested and optimized for:
- macOS Tahoe 26.3.1+

It may work on earlier versions (macOS Monterey 12.x, macOS Ventura 13.x, macOS Sonoma 14.x), but we recommend testing on a non-critical system first.

**中文：**
本工具专门针对以下版本进行测试和优化：
- macOS Tahoe 26.3.1+

它可能在早期版本（macOS Monterey 12.x、macOS Ventura 13.x、macOS Sonoma 14.x）上也能工作，但我们建议先在非关键系统上测试。

### Q5: Will this prevent App Store app updates? / 这会阻止 App Store 应用更新吗？

**English:**
No. This tool only blocks macOS system updates. You can still update your applications from the App Store manually.

**中文：**
不会。这个工具只阻止 macOS 系统更新。您仍然可以手动从 App Store 更新您的应用程序。

## Technical Questions / 技术问题

### Q6: How does this tool work? / 这个工具是如何工作的？

**English:**
This tool uses three methods:
1. **System Preferences**: Disables automatic update checking, downloading, and installation
2. **Hosts File**: Blocks Apple update servers by redirecting them to localhost
3. **Cache Cleanup**: Removes downloaded update files

**中文：**
这个工具使用三种方法：
1. **系统偏好设置**：禁用自动更新检查、下载和安装
2. **Hosts 文件**：通过将 Apple 更新服务器重定向到本地主机来阻止它们
3. **缓存清理**：移除已下载的更新文件

### Q7: What does "TLS error" mean when checking for updates? / 检查更新时显示"TLS 错误"是什么意思？

**English:**
This is expected behavior. When the tool blocks `swscan.apple.com` in the hosts file, the system tries to connect to localhost instead of Apple's server. Since localhost doesn't have Apple's TLS certificate, you see a TLS error. This confirms the blocking is working.

**中文：**
这是预期行为。当工具在 hosts 文件中阻止 `swscan.apple.com` 时，系统尝试连接到本地主机而不是 Apple 的服务器。由于本地主机没有 Apple 的 TLS 证书，您会看到 TLS 错误。这证实了阻止正在生效。

### Q8: Can I partially disable updates? / 我可以部分禁用更新吗？

**English:**
The tool disables all automatic update features. If you want more granular control, you can manually modify the scripts to only disable specific features.

**中文：**
该工具禁用所有自动更新功能。如果您想要更细粒度的控制，可以手动修改脚本以仅禁用特定功能。

### Q9: Will this survive macOS updates? / 这会在 macOS 更新后保留吗？

**English:**
System preferences and hosts file modifications should survive minor updates. However, major macOS upgrades might reset some settings. We recommend running the status check after any macOS update.

**中文：**
系统偏好设置和 hosts 文件修改应该在小更新后保留。但是，主要的 macOS 升级可能会重置某些设置。我们建议在任何 macOS 更新后运行状态检查。

### Q10: Why are some update services still running? / 为什么某些更新服务仍在运行？

**English:**
Some core update services are protected by macOS System Integrity Protection (SIP) and cannot be stopped. However, they are configured not to perform any update actions, and combined with hosts blocking, updates cannot occur.

**中文：**
某些核心更新服务受 macOS 系统完整性保护（SIP）保护，无法停止。但是，它们被配置为不执行任何更新操作，并且配合 hosts 阻止，更新无法发生。

## Troubleshooting / 故障排除

### Q11: The System Settings icon still shows a red badge / 系统设置图标仍显示红点

**English:**
Try running the `remove-badge.sh` script. If it persists, restart your Mac or log out and log back in.

**中文：**
尝试运行 `remove-badge.sh` 脚本。如果仍然存在，请重启 Mac 或注销并重新登录。

### Q12: I accidentally ran the disable script, how do I restore? / 我不小心运行了禁用脚本，如何恢复？

**English:**
Simply run the restore script:
```bash
sudo ./scripts/restore-updates.sh
```

**中文：**
只需运行恢复脚本：
```bash
sudo ./scripts/restore-updates.sh
```

### Q13: The script says "Operation not permitted" / 脚本显示"不允许操作"

**English:**
Make sure you:
1. Are running the script with `sudo`
2. Have System Integrity Protection (SIP) enabled (this is normal, some operations are protected)
3. Are not on a managed/enterprise Mac with additional restrictions

**中文：**
请确保您：
1. 使用 `sudo` 运行脚本
2. 启用了系统完整性保护（SIP）（这是正常的，某些操作受保护）
3. 不在具有额外限制的管理/企业 Mac 上

## Security Questions / 安全问题

### Q14: Is it safe to disable macOS updates long-term? / 长期禁用 macOS 更新安全吗？

**English:**
Generally, no. Security updates are important for protecting your system. Only disable updates if you:
- Have a specific reason (e.g., avoiding a problematic update)
- Regularly check for security updates manually
- Plan to re-enable updates periodically

**中文：**
一般来说，不安全。安全更新对于保护您的系统很重要。只有在以下情况下才禁用更新：
- 有特定原因（例如，避免有问题的更新）
- 定期手动检查安全更新
- 计划定期重新启用更新

### Q15: Can this tool be used maliciously? / 这个工具可以被恶意使用吗？

**English:**
This tool is designed for legitimate use cases where users want to control their update behavior. We provide full restore functionality and encourage responsible use.

**中文：**
此工具专为希望控制其更新行为的用户的合法用例而设计。我们提供完整的恢复功能并鼓励负责任的使用。

## Still have questions? / 还有问题？

If your question isn't answered here, please:
- Open an issue on GitHub
- Check the technical documentation (TECHNICAL.md)

如果您的問題沒有在這裡得到解答，請：
- 在 GitHub 上開啟 issue
- 查看技術文檔 (TECHNICAL.md)
