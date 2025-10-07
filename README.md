# CentOS 6.2 用 open-vm-tools オフラインインストーラー

CentOS 6.2の仮想マシン上で、オフライン環境においてopen-vm-toolsとその依存関係をRPMパッケージでインストールするためのbashスクリプトです。

## 概要

このプロジェクトは、インターネット接続のないCentOS 6.2環境でopen-vm-toolsをインストールするためのソリューションを提供します。事前にダウンロードしたRPMパッケージを使用して、open-vm-toolsとその依存関係を一括でインストールします。

## 特徴

- ✅ オフライン環境での動作
- ✅ 依存関係を含む一括インストール
- ✅ エラーハンドリングとログ出力
- ✅ サービスの自動起動設定
- ✅ わかりやすい日本語メッセージ

## 前提条件

- CentOS 6.2 (x86_64)
- root権限またはsudo権限
- 事前にダウンロードしたRPMパッケージ

## 必要なRPMパッケージ

open-vm-toolsをインストールするには、以下のRPMパッケージが必要です：

### 基本パッケージ
- `open-vm-tools` - VMware Tools本体
- `open-vm-tools-desktop` - デスクトップ機能（オプション）

### 依存関係（一般的なもの）
- `glib2` - GLibライブラリ
- `libdnet` - ネットワークライブラリ
- `libmspack` - Microsoft圧縮形式ライブラリ
- `xmlsec1` - XML署名ライブラリ
- `xmlsec1-openssl` - xmlsec1のOpenSSLバインディング
- `fuse-libs` - FUSEライブラリ
- `libicu` - Unicode処理ライブラリ

**注意**: 実際の依存関係はopen-vm-toolsのバージョンや既存のシステム構成により異なる場合があります。

## RPMパッケージの取得方法

### 方法1: インターネット接続のある別マシンでダウンロード

```bash
# CentOS 6のリポジトリからダウンロード
yumdownloader --resolve open-vm-tools

# または、依存関係を含めてダウンロード
yum install --downloadonly --downloaddir=./rpms open-vm-tools
```

### 方法2: CentOS 6.2のISOイメージから抽出

CentOS 6.2のインストールメディアにRPMパッケージが含まれている場合があります。

### 方法3: 公式リポジトリミラーからダウンロード

- CentOS Vaultミラー: http://vault.centos.org/6.2/
- 必要なRPMファイルを手動でダウンロード

## インストール手順

### 1. リポジトリのクローンまたはダウンロード

```bash
git clone https://github.com/phssakaigawa/legacy-cent62-offline-open-vm-tools-installer.git
cd legacy-cent62-offline-open-vm-tools-installer
```

### 2. RPMファイルの配置

ダウンロードしたRPMファイルを `rpms/` ディレクトリに配置します：

```bash
# RPMファイルをrpms/ディレクトリにコピー
cp /path/to/your/*.rpm rpms/
```

配置後のディレクトリ構造：
```
legacy-cent62-offline-open-vm-tools-installer/
├── install-open-vm-tools.sh
├── rpms/
│   ├── open-vm-tools-*.rpm
│   ├── glib2-*.rpm
│   ├── libdnet-*.rpm
│   └── ... (その他の依存RPM)
└── README.md
```

### 3. インストールスクリプトの実行

```bash
# 実行権限を付与
chmod +x install-open-vm-tools.sh

# スクリプトを実行（root権限が必要）
sudo ./install-open-vm-tools.sh
```

### 4. インストールの確認

```bash
# サービスの状態確認
sudo service vmtoolsd status

# バージョン確認
vmware-toolbox-cmd -v

# 自動起動の確認
chkconfig --list vmtoolsd
```

## スクリプトの動作

`install-open-vm-tools.sh` は以下の処理を実行します：

1. **権限チェック**: root権限で実行されているか確認
2. **ファイル確認**: rpms/ディレクトリとRPMファイルの存在を確認
3. **インストール確認**: インストールするRPMファイルのリストを表示し、確認を求める
4. **RPMインストール**: すべてのRPMパッケージを一括インストール
5. **サービス起動**: vmtoolsdサービスを起動
6. **自動起動設定**: システム起動時の自動起動を設定

## トラブルシューティング

### エラー: "RPMファイルが見つかりません"

**原因**: rpms/ディレクトリにRPMファイルが配置されていない

**解決方法**:
```bash
# RPMファイルを確認
ls -l rpms/*.rpm

# RPMファイルが存在しない場合は配置する
cp /path/to/rpms/*.rpm rpms/
```

### エラー: "依存関係が不足しています"

**原因**: 必要な依存RPMパッケージが不足している

**解決方法**:
1. エラーメッセージで表示された不足パッケージを確認
2. 該当するRPMファイルを入手してrpms/ディレクトリに配置
3. スクリプトを再実行

### サービスが起動しない

**確認事項**:
```bash
# サービスの状態確認
service vmtoolsd status

# ログの確認
tail -f /var/log/messages

# 手動起動
service vmtoolsd start
```

### 既存のVMware Toolsとの競合

**解決方法**:
```bash
# 古いVMware Toolsをアンインストール
vmware-uninstall-tools.pl

# または、RPMでインストールされている場合
rpm -qa | grep -i vmware
rpm -e <package-name>
```

## 注意事項

- このスクリプトはCentOS 6.2専用です。他のバージョンでは動作しない可能性があります
- VMware vSphere/ESXiのバージョンと互換性のあるopen-vm-toolsバージョンを選択してください
- オフライン環境での使用を前提としているため、インターネット接続は不要です
- 既存のVMware Toolsがインストールされている場合は、事前にアンインストールしてください

## ライセンス

このプロジェクトはMITライセンスの下で公開されています。

## 貢献

バグ報告や機能追加の提案は、GitHubのIssuesまでお願いします。

## 関連リンク

- [open-vm-tools 公式ドキュメント](https://github.com/vmware/open-vm-tools)
- [CentOS Vault](http://vault.centos.org/)
- [VMware Tools ドキュメント](https://docs.vmware.com/)

## 作成者

- Devin AI Integration
- Link to Devin run: https://app.devin.ai/sessions/9347945ea48f41b99908f28f0c0a2ad8
