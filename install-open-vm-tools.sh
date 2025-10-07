#!/bin/bash


set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RPM_DIR="${SCRIPT_DIR}/rpms"

if [ "$EUID" -ne 0 ]; then 
    log_error "このスクリプトはroot権限で実行する必要があります"
    log_error "使用方法: sudo $0"
    exit 1
fi

log_info "CentOS 6.2 用 open-vm-tools オフラインインストーラー"
log_info "=============================================="

if [ ! -d "$RPM_DIR" ]; then
    log_error "RPMディレクトリが見つかりません: $RPM_DIR"
    exit 1
fi

RPM_COUNT=$(find "$RPM_DIR" -name "*.rpm" 2>/dev/null | wc -l)
if [ "$RPM_COUNT" -eq 0 ]; then
    log_error "RPMファイルが見つかりません"
    log_error "rpms/ディレクトリにRPMファイルを配置してください"
    log_error "詳細は rpms/README.md を参照してください"
    exit 1
fi

log_info "検出されたRPMファイル数: $RPM_COUNT"

log_info ""
log_info "以下のRPMファイルをインストールします:"
find "$RPM_DIR" -name "*.rpm" -exec basename {} \; | sort
log_info ""

read -p "インストールを続行しますか? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    log_warn "インストールがキャンセルされました"
    exit 0
fi


log_info ""
log_info "RPMパッケージのインストールを開始します..."
log_info ""


RPM_FILES=$(find "$RPM_DIR" -name "*.rpm" | tr '\n' ' ')

log_info "RPMパッケージをインストール中..."
if rpm -Uvh --replacepkgs --replacefiles "$RPM_FILES"; then
    log_info "RPMパッケージのインストールが完了しました"
else
    log_error "RPMパッケージのインストールに失敗しました"
    log_error "依存関係が不足している可能性があります"
    log_error "rpms/README.md を参照して、必要なRPMファイルを確認してください"
    exit 1
fi

log_info ""
log_info "open-vm-toolsサービスの設定を行います..."

SERVICE_NAME="vmtoolsd"

if [ -f "/etc/init.d/$SERVICE_NAME" ] || [ -f "/etc/rc.d/init.d/$SERVICE_NAME" ]; then
    log_info "サービスを起動しています: $SERVICE_NAME"
    
    if service $SERVICE_NAME start; then
        log_info "サービスが正常に起動しました"
    else
        log_warn "サービスの起動に失敗しました（既に起動している可能性があります）"
    fi
    
    log_info "システム起動時の自動起動を設定しています..."
    if chkconfig $SERVICE_NAME on; then
        log_info "自動起動の設定が完了しました"
    else
        log_warn "自動起動の設定に失敗しました"
    fi
else
    log_warn "サービスファイルが見つかりません: $SERVICE_NAME"
    log_warn "手動でサービスを起動する必要がある場合があります"
fi

log_info ""
log_info "=============================================="
log_info "open-vm-toolsのインストールが完了しました！"
log_info "=============================================="
log_info ""
log_info "確認コマンド:"
log_info "  - サービス状態確認: service $SERVICE_NAME status"
log_info "  - バージョン確認: vmware-toolbox-cmd -v"
log_info ""

exit 0
