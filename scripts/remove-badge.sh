#!/bin/bash
#
# macOS Update Blocker - Remove Badge Script
# macOS 更新禁用工具 - 移除红点脚本
#
# Description: Remove notification badge from System Settings
# 描述: 移除系统设置中的通知红点
#
# Usage: ./remove-badge.sh
# 用法: ./remove-badge.sh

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
    echo "🔴 Remove Notification Badge / 移除通知红点"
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

# Function: Print info / 打印信息
print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Function: Check current badge status / 检查当前红点状态
check_badge_status() {
    local badge=$(defaults read com.apple.systempreferences AttentionPrefBundleIDs 2>/dev/null | grep "com.apple.preferences.softwareupdate" | grep -o '[0-9]\+' || echo "0")
    echo "$badge"
}

# Function: Remove badge using defaults / 使用 defaults 移除红点
remove_badge_defaults() {
    print_info "Removing badge using preferences... / 正在使用偏好设置移除红点..."
    
    # Reset badge for Software Update / 重置软件更新红点
    defaults write com.apple.systempreferences AttentionPrefBundleIDs -dict 2>/dev/null || true
    defaults write com.apple.systempreferences AttentionPrefBundleIDs -dict-add "com.apple.preferences.softwareupdate" 0 2>/dev/null || true
    
    print_success "Badge reset in preferences / 偏好设置中已重置红点"
}

# Function: Clear recommended updates / 清除推荐更新
clear_recommended_updates() {
    print_info "Clearing recommended updates... / 正在清除推荐更新..."
    
    # Clear recommended updates list / 清除推荐更新列表
    defaults write com.apple.SoftwareUpdate RecommendedUpdates -array 2>/dev/null || true
    
    # Clear other update notifications / 清除其他更新通知
    defaults delete com.apple.SoftwareUpdate LastRecommendedUpdatesAvailable 2>/dev/null || true
    defaults delete com.apple.SoftwareUpdate LastRecommendedMajorOSBundleIdentifier 2>/dev/null || true
    
    print_success "Recommended updates cleared / 推荐更新已清除"
}

# Function: Restart Dock / 重启 Dock
restart_dock() {
    print_info "Restarting Dock to apply changes... / 正在重启 Dock 以应用更改..."
    
    # Kill Dock / 结束 Dock
    killall Dock 2>/dev/null || true
    
    # Wait for Dock to restart / 等待 Dock 重启
    sleep 2
    
    print_success "Dock restarted / Dock 已重启"
}

# Function: Additional cleanup / 额外清理
additional_cleanup() {
    print_info "Performing additional cleanup... / 正在执行额外清理..."
    
    # Clear notification center preferences / 清除通知中心偏好设置
    defaults delete com.apple.notificationcenterui 2>/dev/null || true
    
    # Clear user notification cache / 清除用户通知缓存
    rm -rf ~/Library/Caches/com.apple.notificationcenter 2>/dev/null || true
    
    print_success "Additional cleanup completed / 额外清理已完成"
}

# Function: Check if notification is suppressed / 检查通知是否被抑制
check_notification_suppression() {
    print_info "Checking notification suppression... / 正在检查通知抑制..."
    
    # Check if Do Not Disturb is enabled / 检查是否启用了勿扰模式
    local dnd_status=$(defaults read com.apple.controlcenter "NSStatusItem Visible DoNotDisturb" 2>/dev/null || echo "0")
    
    if [[ "$dnd_status" == "1" ]]; then
        print_warning "Do Not Disturb is enabled, this may affect notifications / 勿扰模式已启用，这可能会影响通知"
    fi
}

# Function: Verify badge removal / 验证红点移除
verify_removal() {
    print_info "Verifying badge removal... / 正在验证红点移除..."
    
    sleep 1
    
    local badge=$(check_badge_status)
    
    if [[ "$badge" == "0" ]]; then
        print_success "Badge successfully removed! / 红点已成功移除！"
        return 0
    else
        print_warning "Badge may still be present (value: $badge) / 红点可能仍存在（值: $badge）"
        return 1
    fi
}

# Main function / 主函数
main() {
    print_header
    
    # Check initial status / 检查初始状态
    local initial_badge=$(check_badge_status)
    print_info "Initial badge status: $initial_badge / 初始红点状态: $initial_badge"
    
    if [[ "$initial_badge" == "0" ]]; then
        print_success "Badge is already cleared! / 红点已经清除！"
        echo ""
        exit 0
    fi
    
    echo ""
    
    # Execute steps / 执行步骤
    remove_badge_defaults
    clear_recommended_updates
    check_notification_suppression
    additional_cleanup
    restart_dock
    
    echo ""
    
    # Verify / 验证
    if verify_removal; then
        echo ""
        print_success "Notification badge has been successfully removed!"
        print_success "通知红点已成功移除！"
        echo ""
        print_info "If the badge still appears, try: / 如果红点仍然出现，请尝试："
        print_info "  1. Restart your Mac / 重启您的 Mac"
        print_info "  2. Log out and log back in / 注销并重新登录"
        print_info "  3. Wait a few minutes for changes to take effect / 等待几分钟让更改生效"
    else
        echo ""
        print_warning "Badge removal may need additional steps."
        print_warning "红点移除可能需要额外步骤。"
        echo ""
        print_info "Please try the following: / 请尝试以下操作："
        print_info "  1. Restart your Mac / 重启您的 Mac"
        print_info "  2. Check System Settings manually / 手动检查系统设置"
    fi
    
    echo ""
}

# Run main function / 运行主函数
main "$@"
