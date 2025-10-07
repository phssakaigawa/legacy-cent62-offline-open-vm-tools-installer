# RPMファイル配置ディレクトリ

このディレクトリには、open-vm-toolsとその依存関係のRPMパッケージを配置します。

## 必要なRPMファイル

以下は、CentOS 6.2でopen-vm-toolsをインストールする際に一般的に必要となるRPMパッケージのリストです。実際の依存関係は、システムの構成やopen-vm-toolsのバージョンによって異なる場合があります。

### 必須パッケージ

1. **open-vm-tools** (本体)
   - ファイル例: `open-vm-tools-10.x.x-x.el6.x86_64.rpm`
   - VMware Tools本体

2. **glib2**
   - ファイル例: `glib2-2.x.x-x.el6.x86_64.rpm`
   - GLibライブラリ（基本的な構造とユーティリティ）

3. **libdnet**
   - ファイル例: `libdnet-1.x-x.el6.x86_64.rpm`
   - ネットワーク関連ライブラリ

4. **libmspack**
   - ファイル例: `libmspack-0.x-x.el6.x86_64.rpm`
   - Microsoft圧縮形式ライブラリ

### 推奨パッケージ

5. **xmlsec1**
   - ファイル例: `xmlsec1-1.x.x-x.el6.x86_64.rpm`
   - XML署名ライブラリ

6. **xmlsec1-openssl**
   - ファイル例: `xmlsec1-openssl-1.x.x-x.el6.x86_64.rpm`
   - xmlsec1のOpenSSLバインディング

7. **fuse-libs**
   - ファイル例: `fuse-libs-2.x.x-x.el6.x86_64.rpm`
   - FUSE（Filesystem in Userspace）ライブラリ

8. **libicu**
   - ファイル例: `libicu-4.x.x-x.el6.x86_64.rpm`
   - Unicode処理ライブラリ

### オプションパッケージ

9. **open-vm-tools-desktop** (デスクトップ環境向け)
   - ファイル例: `open-vm-tools-desktop-10.x.x-x.el6.x86_64.rpm`
   - デスクトップ機能（画面解像度の自動調整など）

10. **gtkmm24**
    - ファイル例: `gtkmm24-2.x.x-x.el6.x86_64.rpm`
    - デスクトップ機能で使用（open-vm-tools-desktopをインストールする場合）

## RPMファイルの取得方法

### 方法1: yumdownloader（別マシンで実行）

インターネット接続のあるCentOS 6マシンで以下を実行：

```bash
# yum-utilsをインストール
yum install yum-utils

# open-vm-toolsと依存関係をダウンロード
yumdownloader --resolve open-vm-tools
```

### 方法2: yum --downloadonly（別マシンで実行）

```bash
# ダウンロード専用でインストール
yum install --downloadonly --downloaddir=./rpms open-vm-tools
```

### 方法3: CentOS Vaultから直接ダウンロード

1. CentOS Vault（http://vault.centos.org/6.2/）にアクセス
2. 必要なRPMファイルを検索してダウンロード
3. このディレクトリに配置

### 方法4: rpmfind.netを利用

1. https://rpmfind.net/ にアクセス
2. パッケージ名で検索
3. CentOS 6.2 (el6) 用のRPMをダウンロード

## ファイル配置例

```bash
# RPMファイルをこのディレクトリにコピー
cp /path/to/downloads/*.rpm /path/to/legacy-cent62-offline-open-vm-tools-installer/rpms/

# 配置されたファイルを確認
ls -lh
```

配置後の例：
```
rpms/
├── glib2-2.28.8-4.el6.x86_64.rpm
├── libdnet-1.12-6.el6.x86_64.rpm
├── libmspack-0.0.20060920alpha-8.el6.x86_64.rpm
├── open-vm-tools-10.1.0-1.el6.x86_64.rpm
├── xmlsec1-1.2.16-2.el6.x86_64.rpm
└── xmlsec1-openssl-1.2.16-2.el6.x86_64.rpm
```

## 依存関係の確認

RPMファイルをダウンロードした後、依存関係を確認するには：

```bash
# 各RPMの依存関係を確認
rpm -qpR open-vm-tools-*.rpm
```

不足している依存関係がある場合は、該当するRPMファイルを追加でダウンロードして配置してください。

## 注意事項

- ファイル名のバージョン番号は例です。実際のバージョンはダウンロード時期により異なります
- すべてのRPMファイルは `x86_64` アーキテクチャ用である必要があります
- `el6` (Enterprise Linux 6) または `centos6` のタグが付いたRPMを選択してください
- 依存関係が複雑な場合は、`yumdownloader --resolve` の使用を推奨します

## トラブルシューティング

### "failed dependencies" エラーが出る場合

1. エラーメッセージで指定された不足パッケージを確認
2. そのパッケージのRPMファイルを入手
3. このディレクトリに追加
4. インストールスクリプトを再実行

### RPMファイルのバージョン互換性

- CentOS 6.2用のRPMを使用してください
- CentOS 6.xシリーズであれば、多くの場合互換性があります
- CentOS 7以降のRPMは使用できません

### アーキテクチャの確認

```bash
# システムのアーキテクチャを確認
uname -m

# RPMのアーキテクチャを確認
rpm -qp --queryformat '%{ARCH}\n' open-vm-tools-*.rpm
```

両方が `x86_64` であることを確認してください。
