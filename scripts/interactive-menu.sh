#!/bin/bash
#
# macOS Update Blocker - Interactive Menu
# macOS 更新禁用工具 - 交互式菜单
#
# Description: User-friendly interactive menu for managing macOS updates
# 描述: 用于管理 macOS 更新的用户友好交互式菜单
#
# Usage: ./interactive-menu.sh
# 用法: ./interactive-menu.sh

set -e

# Colors / 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# Script directory / 脚本目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Function: Clear screen / 清屏
clear_screen() {
    clear
}

# Function: Print banner / 打印横幅
print_banner() {
    echo ""
    echo -e "${CYAN}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}                                                            ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}macOS Update Blocker / macOS 更新禁用工具${NC}                 ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  ${BLUE}Completely disable macOS automatic updates${NC}                ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  ${BLUE}彻底禁用 macOS 自动更新${NC}                                    ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}                                                            ${CYAN}║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# Function: Print menu / 打印菜单
print_menu() {
    echo -e "${BOLD}Please select an option / 请选择一个选项:${NC}"
    echo ""
    echo -e "  ${GREEN}1.${NC} Disable macOS Updates / 禁用 macOS 更新"
    echo -e "  ${GREEN}2.${NC} Restore macOS Updates / 恢复 macOS 更新"
    echo -e "  ${GREEN}3.${NC} Check Current Status / 检查当前状态"
    echo -e "  ${GREEN}4.${NC} Remove Notification Badge / 移除通知红点"
    echo ""
    echo -e "  ${YELLOW}5.${NC} View Documentation / 查看文档"
    echo -e "  ${YELLOW}6.${NC} About / 关于"
    echo ""
    echo -e "  ${RED}0.${NC} Exit / 退出"
    echo ""
}

# Function: Get user input / 获取用户输入
get_input() {
    read -p "Enter your choice / 输入您的选择: " choice
    echo "$choice"
}

# Function: Run script with sudo / 使用 sudo 运行脚本
run_with_sudo() {
    local script=$1
    
    if [[ $EUID -ne 0 ]]; then
        echo -e "${YELLOW}Administrator privileges required / 需要管理员权限${NC}"
        sudo "$SCRIPT_DIR/$script"
    else
        "$SCRIPT_DIR/$script"
    fi
}

# Function: Option 1 - Disable updates / 选项1 - 禁用更新
option_disable() {
    clear_screen
    print_banner
    echo -e "${YELLOW}⚠️  You are about to DISABLE macOS updates / 您即将禁用 macOS 更新${NC}"
    echo ""
    echo "This will: / 这将:"
    echo "  • Disable automatic update checking / 禁用自动更新检查"
    echo "  • Disable automatic update downloading / 禁用自动更新下载"
    echo "  • Disable automatic update installation / 禁用自动更新安装"
    echo "  • Block Apple update servers / 阻止 Apple 更新服务器"
    echo ""
    read -p "Are you sure? (yes/no) / 确定吗？(yes/no): " confirm
    
    if [[ "$confirm" == "yes" ]]; then
        echo ""
        run_with_sudo "disable-updates.sh"
        echo ""
        read -p "Press Enter to continue... / 按 Enter 继续..."
    fi
}

# Function: Option 2 - Restore updates / 选项2 - 恢复更新
option_restore() {
    clear_screen
    print_banner
    echo -e "${YELLOW}🔄 You are about to RESTORE macOS updates / 您即将恢复 macOS 更新${NC}"
    echo ""
    echo "This will: / 这将:"
    echo "  • Enable automatic update checking / 启用自动更新检查"
    echo "  • Enable automatic update downloading / 启用自动更新下载"
    echo "  • Enable automatic update installation / 启用自动更新安装"
    echo "  • Remove hosts blocking / 移除 hosts 阻止"
    echo ""
    read -p "Are you sure? (yes/no) / 确定吗？(yes/no): " confirm
    
    if [[ "$confirm" == "yes" ]]; then
        echo ""
        run_with_sudo "restore-updates.sh"
        echo ""
        read -p "Press Enter to continue... / 按 Enter 继续..."
    fi
}

# Function: Option 3 - Check status / 选项3 - 检查状态
option_status() {
    clear_screen
    print_banner
    "$SCRIPT_DIR/check-status.sh"
    echo ""
    read -p "Press Enter to continue... / 按 Enter 继续..."
}

# Function: Option 4 - Remove badge / 选项4 - 移除红点
option_badge() {
    clear_screen
    print_banner
    "$SCRIPT_DIR/remove-badge.sh"
    echo ""
    read -p "Press Enter to continue... / 按 Enter 继续..."
}

# Function: Option 5 - Documentation / 选项5 - 文档
option_docs() {
    clear_screen
    print_banner
    echo -e "${BOLD}Documentation / 文档:${NC}"
    echo ""
    echo "Select document to view / 选择要查看的文档:"
    echo ""
    echo "  1. README (Main documentation)"
    echo "  2. FAQ (Frequently Asked Questions / 常见问题)"
    echo "  3. TECHNICAL (Technical details / 技术细节)"
    echo "  4. DISCLAIMER (Disclaimer / 免责声明)"
    echo "  5. USAGE (Usage guide / 使用指南)"
    echo ""
    echo "  0. Back to menu / 返回菜单"
    echo ""
    
    read -p "Enter choice / 输入选择: " doc_choice
    
    case $doc_choice in
        1)
            less "$SCRIPT_DIR/../README.md" 2>/dev/null || cat "$SCRIPT_DIR/../README.md"
            ;;
        2)
            less "$SCRIPT_DIR/../docs/FAQ.md" 2>/dev/null || cat "$SCRIPT_DIR/../docs/FAQ.md"
            ;;
        3)
            less "$SCRIPT_DIR/../docs/TECHNICAL.md" 2>/dev/null || cat "$SCRIPT_DIR/../docs/TECHNICAL.md"
            ;;
        4)
            less "$SCRIPT_DIR/../docs/DISCLAIMER.md" 2>/dev/null || cat "$SCRIPT_DIR/../docs/DISCLAIMER.md"
            ;;
        5)
            less "$SCRIPT_DIR/../docs/USAGE.md" 2>/dev/null || cat "$SCRIPT_DIR/../docs/USAGE.md"
            ;;
        0)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice / 无效选择${NC}"
            sleep 1
            ;;
    esac
    
    echo ""
    read -p "Press Enter to continue... / 按 Enter 继续..."
}

# Function: Option 6 - About / 选项6 - 关于
option_about() {
    clear_screen
    print_banner
    echo -e "${BOLD}About / 关于${NC}"
    echo ""
    echo "macOS Update Blocker"
    echo "Version / 版本: 1.0.0"
    echo ""
    echo "Supported OS / 支持系统:"
    echo "  macOS Tahoe 26.3.1+"
    echo ""
    echo "License / 许可证: MIT License"
    echo ""
    echo "Repository / 仓库:"
    echo "  https://github.com/yourusername/macos-update-blocker"
    echo ""
    echo -e "${YELLOW}⚠️  Disclaimer / 免责声明:${NC}"
    echo "  This tool is for educational purposes only."
    echo "  Use at your own risk."
    echo "  本工具仅供教育目的使用，使用风险自负。"
    echo ""
    read -p "Press Enter to continue... / 按 Enter 继续..."
}

# Function: Option 0 - Exit / 选项0 - 退出
option_exit() {
    clear_screen
    echo ""
    echo -e "${GREEN}Thank you for using macOS Update Blocker!${NC}"
    echo -e "${GREEN}感谢您使用 macOS 更新禁用工具！${NC}"
    echo ""
    exit 0
}

# Main loop / 主循环
main() {
    while true; do
        clear_screen
        print_banner
        print_menu
        
        choice=$(get_input)
        
        case $choice in
            1)
                option_disable
                ;;
            2)
                option_restore
                ;;
            3)
                option_status
                ;;
            4)
                option_badge
                ;;
            5)
                option_docs
                ;;
            6)
                option_about
                ;;
            0)
                option_exit
                ;;
            *)
                echo -e "${RED}Invalid option, please try again / 无效选项，请重试${NC}"
                sleep 1
                ;;
        esac
    done
}

# Check if running in terminal / 检查是否在终端中运行
if [[ ! -t 0 ]]; then
    echo "This script must be run in a terminal / 此脚本必须在终端中运行"
    exit 1
fi

# Run main function / 运行主函数
main "$@"
