#!/bin/bash
#
# macOS Update Blocker - Restore Script
# macOS 更新禁用工具 - 恢复脚本
#
# Description: Restore macOS automatic updates functionality
# 描述: 恢复 macOS 自动更新功能
#
# Supported OS: macOS Tahoe 26.3.1+
# 支持系统: macOS Tahoe 26.3.1+
#
# Usage: sudo ./restore-updates.sh
# 用法: sudo ./restore-updates.sh

set -e

# Colors / 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function: Print header / 打印标题
print_header() {
    echo ""
    echo "========================================"
    echo "🔄 Restore macOS Updates / 恢复 macOS 更新"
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

# Function: Find backup / 查找备份
find_backup() {
    local last_backup_file="/tmp/macos-update-blocker-last-backup"
    
    if [[ -f "$last_backup_file" ]]; then
        BACKUP_DIR=$(cat "$last_backup_file")
        if [[ -d "$BACKUP_DIR" ]]; then
            print_info "Found backup at: $BACKUP_DIR / 找到备份位于: $BACKUP_DIR"
            return 0
        fi
    fi
    
    # Search for backups / 搜索备份
    BACKUP_DIR=$(find /tmp -name "macos-update-blocker-backup-*" -type d 2>/dev/null | sort -r | head -1)
    
    if [[ -n "$BACKUP_DIR" && -d "$BACKUP_DIR" ]]; then
        print_info "Found backup at: $BACKUP_DIR / 找到备份位于: $BACKUP_DIR"
        return 0
    fi
    
    return 1
}

# Function: Restore from backup / 从备份恢复
restore_from_backup() {
    if find_backup; then
        print_info "Restoring from backup... / 正在从备份恢复..."
        
        # Restore hosts file / 恢复 hosts 文件
        if [[ -f "$BACKUP_DIR/hosts.backup" ]]; then
            cp "$BACKUP_DIR/hosts.backup" /etc/hosts
            print_success "Hosts file restored / Hosts 文件已恢复"
        fi
        
        # Restore preferences / 恢复偏好设置
        if [[ -f "$BACKUP_DIR/softwareupdate.plist" ]]; then
            defaults import /Library/Preferences/com.apple.SoftwareUpdate "$BACKUP_DIR/softwareupdate.plist" 2>/dev/null || true
            print_success "SoftwareUpdate preferences restored / SoftwareUpdate 偏好设置已恢复"
        fi
        
        if [[ -f "$BACKUP_DIR/commerce.plist" ]]; then
            defaults import /Library/Preferences/com.apple.commerce "$BACKUP_DIR/commerce.plist" 2>/dev/null || true
            print_success "Commerce preferences restored / Commerce 偏好设置已恢复"
        fi
        
        return 0
    else
        print_warning "No backup found, will restore to default settings / 未找到备份，将恢复到默认设置"
        return 1
    fi
}

# Function: Restore default settings / 恢复默认设置
restore_default_settings() {
    print_info "Restoring default settings... / 正在恢复默认设置..."
    
    # Enable automatic check / 启用自动检查
    defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled -bool true
    
    # Enable automatic download / 启用自动下载
    defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticDownload -bool true
    
    # Enable automatic macOS updates / 启用自动 macOS 更新
    defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticallyInstallMacOSUpdates -bool true
    
    # Enable critical updates / 启用关键更新
    defaults write /Library/Preferences/com.apple.SoftwareUpdate CriticalUpdateInstall -bool true
    
    # Enable config data install / 启用配置数据安装
    defaults write /Library/Preferences/com.apple.SoftwareUpdate ConfigDataInstall -bool true
    
    # Enable App Store auto update / 启用 App Store 自动更新
    defaults write /Library/Preferences/com.apple.commerce AutoUpdate -bool true
    defaults write /Library/Preferences/com.apple.commerce AutoUpdateRestartRequired -bool true
    
    print_success "Default settings restored / 默认设置已恢复"
}

# Function: Remove hosts blocking / 移除 hosts 阻止
remove_hosts_blocking() {
    print_info "Removing hosts blocking... / 正在移除 hosts 阻止..."
    
    # Check if our blocking exists / 检查是否存在我们的阻止
    if ! grep -q "macOS Update Blocker" /etc/hosts; then
        print_warning "No hosts blocking found / 未找到 hosts 阻止"
        return
    fi
    
    # Create temp file / 创建临时文件
    TEMP_HOSTS=$(mktemp)
    
    # Remove our blocking entries / 移除我们的阻止条目
    sed '/# macOS Update Blocker - Disable macOS Updates/,/0.0.0.0 configuration.apple.com/d' /etc/hosts > "$TEMP_HOSTS"
    
    # Also remove any remaining blocked domains / 同时移除任何剩余的阻止域名
    sed -i '' '/127.0.0.1 swscan.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 swcdn.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 swdist.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 swdownload.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 updates-http.cdn-apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 updates.cdn-apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 mesu.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 gdmf.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/127.0.0.1 xp.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    sed -i '' '/0.0.0.0 configuration.apple.com/d' "$TEMP_HOSTS" 2>/dev/null || true
    
    # Move temp file to hosts / 将临时文件移动到 hosts
    mv "$TEMP_HOSTS" /etc/hosts
    
    print_success "Hosts blocking removed / Hosts 阻止已移除"
}

# Function: Restart update services / 重启更新服务
restart_update_services() {
    print_info "Restarting update services... / 正在重启更新服务..."
    
    # Load services / 加载服务
    launchctl load -w /System/Library/LaunchDaemons/com.apple.softwareupdated.plist 2>/dev/null || true
    launchctl load -w /System/Library/LaunchDaemons/com.apple.suhelperd.plist 2>/dev/null || true
    launchctl load -w /System/Library/LaunchDaemons/com.apple.softwareupdate_download_service.plist 2>/dev/null || true
    
    print_success "Update services restarted / 更新服务已重启"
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
        if [[ "$value" == "1" ]]; then
            echo -e "  ${GREEN}✓${NC} $key = $value"
        else
            echo -e "  ${YELLOW}⚠${NC} $key = $value"
        fi
    }
    
    check_setting "AutomaticCheckEnabled"
    check_setting "AutomaticDownload"
    check_setting "AutomaticallyInstallMacOSUpdates"
    check_setting "CriticalUpdateInstall"
    check_setting "ConfigDataInstall"
    
    # Check Commerce / 检查 Commerce
    local auto_update=$(defaults read /Library/Preferences/com.apple.commerce AutoUpdate 2>/dev/null)
    if [[ "$auto_update" == "1" ]]; then
        echo -e "  ${GREEN}✓${NC} Commerce AutoUpdate = $auto_update"
    else
        echo -e "  ${YELLOW}⚠${NC} Commerce AutoUpdate = $auto_update"
    fi
    
    # Check hosts / 检查 hosts
    if ! grep -q "swscan.apple.com" /etc/hosts; then
        echo -e "  ${GREEN}✓${NC} Hosts blocking removed / Hosts 阻止已移除"
    else
        echo -e "  ${YELLOW}⚠${NC} Hosts blocking still present / Hosts 阻止仍存在"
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
    echo "   This will restore macOS automatic updates."
    echo "   这将恢复 macOS 自动更新。"
    echo ""
    echo "   Your Mac will be able to check for and install updates again."
    echo "   您的 Mac 将能够再次检查和安装更新。"
    echo ""
    read -p "Are you sure you want to continue? (yes/no) / 确定要继续吗？(yes/no): " confirm
    
    if [[ "$confirm" != "yes" ]]; then
        print_info "Operation cancelled / 操作已取消"
        exit 0
    fi
    
    echo ""
    
    # Try to restore from backup first / 首先尝试从备份恢复
    if ! restore_from_backup; then
        # If no backup, restore defaults / 如果没有备份，恢复默认值
        restore_default_settings
    fi
    
    # Remove hosts blocking / 移除 hosts 阻止
    remove_hosts_blocking
    
    # Restart services / 重启服务
    restart_update_services
    
    echo ""
    verify_changes
    
    echo ""
    print_success "macOS updates have been restored! / macOS 更新已恢复！"
    echo ""
    print_info "You can now check for updates in System Settings."
    print_info "您现在可以在系统设置中检查更新了。"
}

# Run main function / 运行主函数
main "$@"
