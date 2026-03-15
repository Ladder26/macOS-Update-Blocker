# macOS Update Blocker

<p align="center">
  <strong>彻底禁止 macOS 系统自动更新 | Completely Disable macOS Automatic Updates</strong>
</p>

<p align="center">
  <a href="#english">English</a> | <a href="#chinese">中文</a>
</p>

---

## <a name="chinese"></a>🇨🇳 中文介绍

### 🎯 项目简介

本项目提供一套完整的脚本工具，帮助您**彻底禁用 macOS 系统的自动更新功能**，包括：

- ❌ 自动检查更新
- ❌ 自动下载更新包
- ❌ 自动安装更新
- ❌ 推送更新通知

### 📋 系统要求

- **支持系统**: macOS Tahoe 26.3.1+
- **测试版本**: macOS Tahoe 26.3.1 (25D2128)
- **权限要求**: 管理员权限 (需要 sudo)

### 🚀 快速开始

#### 方法一：交互式菜单 (推荐)

```bash
# 1. 克隆仓库
git clone https://github.com/yourusername/macos-update-blocker.git
cd macos-update-blocker

# 2. 运行交互式菜单
chmod +x scripts/interactive-menu.sh
./scripts/interactive-menu.sh
```

#### 方法二：直接运行命令行脚本

```bash
# 禁用更新
sudo ./scripts/disable-updates.sh

# 检查状态
./scripts/check-status.sh

# 恢复更新
sudo ./scripts/restore-updates.sh
```

### 📁 项目结构

```
macos-update-blocker/
├── README.md                 # 项目说明
├── LICENSE                   # MIT 许可证
├── CHANGELOG.md              # 更新日志
├── .gitignore               # Git 忽略文件
├── scripts/                 # 脚本目录
│   ├── disable-updates.sh   # 禁用更新主脚本
│   ├── restore-updates.sh   # 恢复更新脚本
│   ├── check-status.sh      # 检查状态脚本
│   ├── remove-badge.sh      # 移除红点脚本
│   └── interactive-menu.sh  # 交互式菜单
├── docs/                    # 文档目录
│   ├── FAQ.md              # 常见问题
│   ├── TECHNICAL.md        # 技术细节
│   ├── DISCLAIMER.md       # 免责声明
│   └── USAGE.md            # 使用指南
└── assets/                  # 资源目录
    └── screenshots/         # 截图
```

### ⚠️ 重要提示

1. **操作前请备份重要数据**
2. **禁用更新可能带来安全风险**，请自行评估
3. 本项目仅供学习和研究使用
4. 建议定期检查安全更新，必要时手动恢复更新

### 🔧 功能特点

- ✅ **多重防护**: 修改系统设置 + hosts 阻止 + 服务禁用
- ✅ **完整撤销**: 提供一键恢复脚本，可随时还原
- ✅ **状态检查**: 实时检查禁用状态
- ✅ **中英双语**: 支持中英文界面
- ✅ **交互友好**: 提供菜单式交互界面

---

## <a name="english"></a>🇺🇸 English Introduction

### 🎯 Project Overview

This project provides a complete set of scripts to **completely disable macOS automatic updates**, including:

- ❌ Automatic update checking
- ❌ Automatic update downloading
- ❌ Automatic update installation
- ❌ Update notifications

### 📋 System Requirements

- **Supported OS**: macOS Tahoe 26.3.1+
- **Tested Version**: macOS Tahoe 26.3.1 (25D2128)
- **Permission Required**: Administrator (sudo required)

### 🚀 Quick Start

#### Method 1: Interactive Menu (Recommended)

```bash
# 1. Clone the repository
git clone https://github.com/yourusername/macos-update-blocker.git
cd macos-update-blocker

# 2. Run interactive menu
chmod +x scripts/interactive-menu.sh
./scripts/interactive-menu.sh
```

#### Method 2: Direct Command Line

```bash
# Disable updates
sudo ./scripts/disable-updates.sh

# Check status
./scripts/check-status.sh

# Restore updates
sudo ./scripts/restore-updates.sh
```

### ⚠️ Important Notes

1. **Please backup important data before operation**
2. **Disabling updates may pose security risks**, please evaluate yourself
3. This project is for educational and research purposes only
4. It is recommended to check security updates regularly and restore updates when necessary

### 🔧 Features

- ✅ **Multiple Protection**: System settings + hosts blocking + service disabling
- ✅ **Complete Restore**: One-click restore script available
- ✅ **Status Check**: Real-time status checking
- ✅ **Bilingual**: Support for Chinese and English
- ✅ **User Friendly**: Menu-based interactive interface

---

## 📄 License / 许可证

This project is licensed under the [MIT License](LICENSE).

本项目采用 [MIT 许可证](LICENSE) 开源。

## 🤝 Contributing / 贡献

Contributions are welcome! Please feel free to submit issues and pull requests.

欢迎贡献！请随时提交 issue 和 pull request。

## 📧 Contact / 联系方式

If you have any questions, please open an issue on GitHub.

如有任何问题，请在 GitHub 上开启 issue。
