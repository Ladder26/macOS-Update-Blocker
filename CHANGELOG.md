# Changelog / 更新日志

All notable changes to this project will be documented in this file.

本项目的所有重要变更都将记录在此文件中。

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/lang/zh-CN/spec/v2.0.0.html).

格式基于 [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)，
并且本项目遵循 [语义化版本规范](https://semver.org/lang/zh-CN/spec/v2.0.0.html)。

## [1.0.0] - 2026-03-15

### Added / 新增

- ✅ Initial release / 初始版本发布
- ✅ Complete macOS update blocking functionality / 完整的 macOS 更新禁用功能
- ✅ Interactive menu script / 交互式菜单脚本
- ✅ Command line scripts / 命令行脚本
  - `disable-updates.sh` - Disable macOS updates / 禁用 macOS 更新
  - `restore-updates.sh` - Restore macOS updates / 恢复 macOS 更新
  - `check-status.sh` - Check current status / 检查当前状态
  - `remove-badge.sh` - Remove notification badge / 移除通知红点
- ✅ Bilingual documentation (Chinese & English) / 中英双语文档
- ✅ Complete documentation set / 完整的文档集合
  - FAQ / 常见问题
  - Technical details / 技术细节
  - Disclaimer / 免责声明
  - Usage guide / 使用指南
- ✅ MIT License / MIT 许可证

### Features / 功能特点

- 🛡️ Multiple protection layers / 多重防护
  - System preferences modification / 系统偏好设置修改
  - Hosts file blocking / Hosts 文件阻止
  - Cache cleanup / 缓存清理
- 🔄 One-click restore / 一键恢复
- 📊 Real-time status checking / 实时状态检查
- 🎯 Support for macOS Tahoe 26.3.1+ / 支持 macOS Tahoe 26.3.1+

### Tested On / 测试环境

- macOS Tahoe 26.3.1 (25D2128)

---

## Release Notes / 发布说明

### Version 1.0.0

**English:**
This is the initial release of macOS Update Blocker. It provides a complete solution for users who want to completely disable automatic macOS updates. The tool has been thoroughly tested on macOS Tahoe 26.3.1.

**中文：**
这是 macOS Update Blocker 的初始版本。它为希望彻底禁用 macOS 自动更新的用户提供了完整的解决方案。该工具已在 macOS Tahoe 26.3.1 上经过充分测试。

---

## Future Plans / 未来计划

### [1.1.0] (Planned / 计划中)

- [ ] Support for more macOS versions / 支持更多 macOS 版本
- [ ] GUI version (SwiftUI) / GUI 版本 (SwiftUI)
- [ ] Scheduled status reports / 定时状态报告
- [ ] Update notification suppression / 更新通知抑制

### [1.2.0] (Planned / 计划中)

- [ ] Backup and restore configuration / 备份和恢复配置
- [ ] Log file management / 日志文件管理
- [ ] Integration with system notifications / 系统集成通知
