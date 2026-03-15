#!/bin/bash
#
# macOS Update Blocker - Disable Script
# macOS 更新禁用工具 - 禁用脚本
#
# Description: Completely disable macOS automatic updates
# 描述: 彻底禁用 macOS 自动更新
#
# Supported OS: macOS Tahoe 26.3.1+
# 支持系统: macOS Tahoe 26.3.1+
#
# Usage: sudo ./disable-updates.sh
# 用法: sudo ./disable-updates.sh

set -e

# Colors / 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory / 脚本目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Function: Print header / 打印标题
print_header() {
    echo ""
    echo "========================================"
    echo "🚫 macOS Update Blocker / macOS 更新禁用工具"
    echo "========================================"
    echo ""
}

# Function: Print success / 打印成功
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# Function: Print warning / 打印警告
print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Function: Print error / 打印错误
print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Function: Print info / 打印信息
print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Function: Check if running as root / 检查是否以 root 运行
check_root() {
    if [[ $EUID -ne 0 ]]; then
        print_error "This script must be run as root (use sudo) / 此脚本必须以 root 运行（使用 sudo）"
        exit 1
    fi
}

# Function: Backup current settings / 备份当前设置
backup_settings() {
    print_info "Creating backup of current settings... / 正在备份当前设置..."
    
    BACKUP_DIR="/tmp/macos-update-blocker-backup-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$BACKUP_DIR"
    
    # Backup hosts file / 备份 hosts 文件
    cp /etc/hosts "$BACKUP_DIR/hosts.backup"
    
    # Backup SoftwareUpdate preferences / 备份 SoftwareUpdate 偏好设置
    defaults export /Library/Preferences/com.apple.SoftwareUpdate "$BACKUP_DIR/softwareupdate.plist" 2>/dev/null || true
    
    # Backup Commerce preferences / 备份 Commerce 偏好设置
    defaults export /Library/Preferences/com.apple.commerce "$BACKUP_DIR/commerce.plist" 2>/dev/null || true
    
    print_success "Backup created at: $BACKUP_DIR / 备份已创建于: $BACKUP_DIR"
    echo "$BACKUP_DIR" > "/tmp/macos-update-blocker-last-backup"
}

# Function: Disable automatic updates / 禁用自动更新
disable_auto_updates() {
    print_info "Disabling automatic update checks... / 正在禁用自动更新检查..."
    
    # Disable automatic check / 禁用自动检查
    defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled -bool false
    
    # Disable automatic download / 禁用自动下载
    defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticDownload -bool false
    
    # Disable automatic macOS updates / 禁用自动 macOS 更新
    defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticallyInstallMacOSUpdates -bool false
    
    # Disable critical updates / 禁用关键更新
    defaults write /Library/Preferences/com.apple.SoftwareUpdate CriticalUpdateInstall -bool false
    
    # Disable config data install / 禁用配置数据安装
    defaults write /Library/Preferences/com.apple.SoftwareUpdate ConfigDataInstall -bool false
    
    # Disable App Store auto update / 禁用 App Store 自动更新
    defaults write /Library/Preferences/com.apple.commerce AutoUpdate -bool false
    defaults write /Library/Preferences/com.apple.commerce AutoUpdateRestartRequired -bool false
    
    print_success "Automatic updates disabled / 自动更新已禁用"
}

# Function: Block update servers / 阻止更新服务器
block_update_servers() {
    print_info "Blocking Apple update servers... / 正在阻止 Apple 更新服务器..."
    
    # Check if already blocked / 检查是否已阻止
    if grep -q "swscan.apple.com" /etc/hosts; then
        print_warning "Update servers already blocked / 更新服务器已被阻止"
        return
    fi
    
    # Add to hosts file / 添加到 hosts 文件
    cat >> /etc/hosts << 'EOF'

# macOS Update Blocker - Disable macOS Updates
# macOS 更新禁用工具 - 禁用 macOS 更新
127.0.0.1 swscan.apple.com
127.0.0.1 swcdn.apple.com
127.0.0.1 swdist.apple.com
127.0.0.1 swdownload.apple.com
127.0.0.1 updates-http.cdn-apple.com
127.0.0.1 updates.cdn-apple.com
127.0.0.1 mesu.apple.com
127.0.0.1 gdmf.apple.com
127.0.0.1 xp.apple.com
0.0.0.0 configuration.apple.com
EOF
    
    print_success "Update servers blocked / 更新服务器已阻止"
}

# Function: Clear update cache / 清除更新缓存
clear_update_cache() {
    print_info "Clearing update cache... / 正在清除更新缓存..."
    
    # Stop update services first / 先停止更新服务
    launchctl stop com.apple.softwareupdated 2>/dev/null || true
    launchctl stop com.apple.mobile.softwareupdated 2>/dev/null || true
    
    # Clear update cache / 清除更新缓存
    rm -rf /Library/Updates/* 2>/dev/null || true
    rm -rf /var/db/softwareupdate/* 2>/dev/null || true
    rm -rf ~/Library/Caches/com.apple.SoftwareUpdate/* 2>/dev/null || true
    rm -rf /System/Library/AssetsV2/com_apple_MobileAsset_MacSoftwareUpdate/* 2>/dev/null || true
    
    print_success "Update cache cleared / 更新缓存已清除"
}

# Function: Remove notification badge / 移除通知红点
remove_notification_badge() {
    print_info "Removing notification badge... / 正在移除通知红点..."
    
    # Reset badge / 重置红点
    defaults write com.apple.systempreferences AttentionPrefBundleIDs -dict 2>/dev/null || true
    defaults write com.apple.systempreferences AttentionPrefBundleIDs -dict-add "com.apple.preferences.softwareupdate" 0 2>/dev/null || true
    
    # Clear recommended updates / 清除推荐更新
    defaults write com.apple.SoftwareUpdate RecommendedUpdates -array 2>/dev/null || true
    
    # Restart Dock / 重启 Dock
    killall Dock 2>/dev/null || true
    
    print_success "Notification badge removed / 通知红点已移除"
}

# Function: Verify changes / 验证更改
verify_changes() {
    print_info "Verifying changes... / 正在验证更改..."
    
    echo ""
    echo "Current Settings / 当前设置:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    # Check each setting / 检查每个设置
    check_setting() {
        local key=$1
        local value=$(defaults read /Library/Preferences/com.apple.SoftwareUpdate "$key" 2>/dev/null)
        if [[ "$value" == "0" ]]; then
            echo -e "  ${GREEN}✓${NC} $key = $value"
        else
            echo -e "  ${RED}✗${NC} $key = $value"
        fi
    }
    
    check_setting "AutomaticCheckEnabled"
    check_setting "AutomaticDownload"
    check_setting "AutomaticallyInstallMacOSUpdates"
    check_setting "CriticalUpdateInstall"
    check_setting "ConfigDataInstall"
    
    # Check Commerce / 检查 Commerce
    local auto_update=$(defaults read /Library/Preferences/com.apple.commerce AutoUpdate 2>/dev/null)
    if [[ "$auto_update" == "0" ]]; then
        echo -e "  ${GREEN}✓${NC} Commerce AutoUpdate = $auto_update"
    else
        echo -e "  ${RED}✗${NC} Commerce AutoUpdate = $auto_update"
    fi
    
    # Check hosts / 检查 hosts
    if grep -q "swscan.apple.com" /etc/hosts; then
        echo -e "  ${GREEN}✓${NC} Hosts blocking enabled / Hosts 阻止已启用"
    else
        echo -e "  ${RED}✗${NC} Hosts blocking not enabled / Hosts 阻止未启用"
    fi
    
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

# Main function / 主函数
main() {
    print_header
    
    # Check root / 检查 root
    check_root
    
    # Confirm / 确认
    echo "⚠️  WARNING / 警告:"
    echo "   This will completely disable macOS automatic updates."
    echo "   这将彻底禁用 macOS 自动更新。"
    echo ""
    echo "   It is recommended to backup your system before proceeding."
    echo "   建议在继续之前备份您的系统。"
    echo ""
    read -p "Are you sure you want to continue? (yes/no) / 确定要继续吗？(yes/no): " confirm
    
    if [[ "$confirm" != "yes" ]]; then
        print_info "Operation cancelled / 操作已取消"
        exit 0
    fi
    
    echo ""
    
    # Execute steps / 执行步骤
    backup_settings
    disable_auto_updates
    block_update_servers
    clear_update_cache
    remove_notification_badge
    
    echo ""
    verify_changes
    
    echo ""
    print_success "macOS updates have been completely disabled! / macOS 更新已彻底禁用！"
    echo ""
    print_info "To restore updates, run: sudo ./restore-updates.sh"
    print_info "要恢复更新，请运行: sudo ./restore-updates.sh"
    echo ""
    print_info "To check status, run: ./check-status.sh"
    print_info "要检查状态，请运行: ./check-status.sh"
}

# Run main function / 运行主函数
main "$@"
