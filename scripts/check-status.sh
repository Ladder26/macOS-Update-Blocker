#!/bin/bash
#
# macOS Update Blocker - Status Check Script
# macOS 更新禁用工具 - 状态检查脚本
#
# Description: Check the current status of macOS update settings
# 描述: 检查 macOS 更新设置的当前状态
#
# Usage: ./check-status.sh
# 用法: ./check-status.sh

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
    echo "📊 macOS Update Status / macOS 更新状态"
    echo "========================================"
    echo ""
}

# Function: Print enabled / 打印已启用
print_enabled() {
    echo -e "  ${RED}✗ Enabled${NC} / ${RED}已启用${NC}"
}

# Function: Print disabled / 打印已禁用
print_disabled() {
    echo -e "  ${GREEN}✓ Disabled${NC} / ${GREEN}已禁用${NC}"
}

# Function: Check setting / 检查设置
check_setting() {
    local key=$1
    local name_en=$2
    local name_cn=$3
    
    local value=$(defaults read /Library/Preferences/com.apple.SoftwareUpdate "$key" 2>/dev/null)
    
    printf "%-40s " "$name_en / $name_cn"
    
    if [[ "$value" == "0" ]]; then
        print_disabled
    else
        print_enabled
    fi
}

# Function: Check hosts / 检查 hosts
check_hosts() {
    printf "%-40s " "Hosts Blocking / Hosts 阻止"
    
    if grep -q "swscan.apple.com" /etc/hosts 2>/dev/null; then
        echo -e "${GREEN}✓ Active${NC} / ${GREEN}已启用${NC}"
    else
        echo -e "${YELLOW}✗ Not Active${NC} / ${YELLOW}未启用${NC}"
    fi
}

# Function: Check cache / 检查缓存
check_cache() {
    printf "%-40s " "Update Cache / 更新缓存"
    
    local cache_size=$(du -sh /var/db/softwareupdate/ 2>/dev/null | awk '{print $1}')
    
    if [[ "$cache_size" == "0B" || "$cache_size" == "" ]]; then
        echo -e "${GREEN}✓ Cleared${NC} / ${GREEN}已清空${NC}"
    else
        echo -e "${YELLOW}! Present ($cache_size)${NC} / ${YELLOW}存在 ($cache_size)${NC}"
    fi
}

# Function: Check services / 检查服务
check_services() {
    echo ""
    echo "Update Services / 更新服务状态:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    local services=(
        "com.apple.softwareupdated"
        "com.apple.mobile.softwareupdated"
        "com.apple.softwareupdate_download_service"
    )
    
    for service in "${services[@]}"; do
        local status=$(launchctl list 2>/dev/null | grep "$service" | awk '{print $1}')
        printf "  %-35s " "$service"
        
        if [[ "$status" == "-" ]]; then
            echo -e "${GREEN}Stopped${NC} / ${GREEN}已停止${NC}"
        elif [[ -n "$status" ]]; then
            echo -e "${YELLOW}Running (PID: $status)${NC} / ${YELLOW}运行中 (PID: $status)${NC}"
        else
            echo -e "${YELLOW}Not Found${NC} / ${YELLOW}未找到${NC}"
        fi
    done
}

# Function: Check overall status / 检查总体状态
check_overall() {
    local disabled_count=0
    local total_checks=7
    
    # Check each setting / 检查每个设置
    local settings=(
        "AutomaticCheckEnabled"
        "AutomaticDownload"
        "AutomaticallyInstallMacOSUpdates"
        "CriticalUpdateInstall"
        "ConfigDataInstall"
    )
    
    for setting in "${settings[@]}"; do
        local value=$(defaults read /Library/Preferences/com.apple.SoftwareUpdate "$setting" 2>/dev/null)
        if [[ "$value" == "0" ]]; then
            ((disabled_count++))
        fi
    done
    
    # Check Commerce / 检查 Commerce
    local auto_update=$(defaults read /Library/Preferences/com.apple.commerce AutoUpdate 2>/dev/null)
    if [[ "$auto_update" == "0" ]]; then
        ((disabled_count++))
    fi
    
    # Check hosts / 检查 hosts
    if grep -q "swscan.apple.com" /etc/hosts 2>/dev/null; then
        ((disabled_count++))
    fi
    
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Summary / 总结:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    if [[ $disabled_count -ge 6 ]]; then
        echo -e "${GREEN}✓ macOS Updates are COMPLETELY DISABLED${NC}"
        echo -e "${GREEN}  macOS 更新已完全禁用${NC}"
    elif [[ $disabled_count -ge 3 ]]; then
        echo -e "${YELLOW}⚠ macOS Updates are PARTIALLY DISABLED${NC}"
        echo -e "${YELLOW}  macOS 更新部分禁用${NC}"
    else
        echo -e "${RED}✗ macOS Updates are ENABLED${NC}"
        echo -e "${RED}  macOS 更新已启用${NC}"
    fi
    
    echo ""
    echo "Disabled Items: $disabled_count / $total_checks / 禁用项目: $disabled_count / $total_checks"
}

# Function: Check system version / 检查系统版本
check_system_version() {
    echo ""
    echo "System Information / 系统信息:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    local version=$(sw_vers -productVersion)
    local build=$(sw_vers -buildVersion)
    
    echo "  macOS Version: $version"
    echo "  Build Version: $build"
    echo "  中文: macOS 版本: $version"
    echo "      构建版本: $build"
    
    # Check if supported / 检查是否支持
    if [[ "$version" == 26.* ]]; then
        echo -e "  Status: ${GREEN}Supported${NC} / ${GREEN}支持${NC}"
    else
        echo -e "  Status: ${YELLOW}Not Tested${NC} / ${YELLOW}未测试${NC}"
    fi
}

# Main function / 主函数
main() {
    print_header
    
    # Check system version / 检查系统版本
    check_system_version
    
    echo ""
    echo "Update Settings / 更新设置:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    # Check each setting / 检查每个设置
    check_setting "AutomaticCheckEnabled" "Automatic Check" "自动检查"
    check_setting "AutomaticDownload" "Automatic Download" "自动下载"
    check_setting "AutomaticallyInstallMacOSUpdates" "Auto Install macOS" "自动安装 macOS"
    check_setting "CriticalUpdateInstall" "Critical Updates" "关键更新"
    check_setting "ConfigDataInstall" "Config Data Install" "配置数据安装"
    
    # Check Commerce / 检查 Commerce
    printf "%-40s " "App Store Auto Update / App Store 自动更新"
    local auto_update=$(defaults read /Library/Preferences/com.apple.commerce AutoUpdate 2>/dev/null)
    if [[ "$auto_update" == "0" ]]; then
        print_disabled
    else
        print_enabled
    fi
    
    # Check hosts / 检查 hosts
    check_hosts
    
    # Check cache / 检查缓存
    check_cache
    
    # Check services / 检查服务
    check_services
    
    # Overall status / 总体状态
    check_overall
    
    echo ""
    echo "========================================"
    echo ""
}

# Run main function / 运行主函数
main "$@"
