# MindMargin

> 読書を、思考の深みへ。

本を起点に思考を深め、世界中の読者と価値観を交換するブックログアプリ。

---

## 技術スタック

| カテゴリ | 技術 |
|----------|------|
| バックエンド | PHP 8.2 / Laravel 11 |
| フロントエンド | JavaScript / Tailwind CSS |
| データベース | MySQL 8.0 |
| Webサーバー | Nginx |
| 開発環境 | Docker / Docker Compose |
| 外部API | Google Books API |

---

## ディレクトリ構成

```
mindmargin/
├── docker/
│   ├── php/
│   │   ├── Dockerfile        # PHP-FPM 8.2 + Composer + Node.js
│   │   └── php.ini           # PHP設定
│   └── nginx/
│       └── default.conf      # Nginx設定
├── src/                      # Laravelプロジェクト（後述の手順で生成）
├── docker-compose.yml
├── .env.example
├── Makefile                  # 便利コマンド集
└── README.md
```

---

## セットアップ手順

### 1. リポジトリをクローン

```bash
git clone <repository-url>
cd mindmargin
```

### 2. Laravel プロジェクトを作成

```bash
# Dockerビルド前にsrcディレクトリへLaravelを配置する
docker run --rm \
  -v $(pwd)/src:/app \
  composer:latest \
  create-project laravel/laravel . --prefer-dist
```

### 3. Dockerイメージをビルド・起動

```bash
make build
# または
docker compose up -d --build
```

### 4. 環境変数の設定

```bash
cp src/.env.example src/.env
# src/.env を編集（DBの設定はデフォルトのままでOK）
# GOOGLE_BOOKS_API_KEY を設定すること
```

### 5. Laravelの初期セットアップ

```bash
make install
# 以下を順番に実行しています:
# - composer install
# - .env.example → .env コピー
# - php artisan key:generate
# - npm install && npm run build
```

### 6. マイグレーション実行

```bash
make migrate
```

### 7. ブラウザで確認

| URL | 説明 |
|-----|------|
| http://localhost | アプリ本体 |
| http://localhost:8080 | phpMyAdmin |

---

## よく使うコマンド

```bash
make up           # 起動
make down         # 停止
make shell        # appコンテナに入る
make migrate      # マイグレーション
make fresh        # DBリセット + seed
make cache-clear  # キャッシュクリア
make logs         # ログ監視
make help         # コマンド一覧
```

---

## Google Books API キーの取得

1. [Google Cloud Console](https://console.cloud.google.com/) にアクセス
2. プロジェクトを作成
3. 「Books API」を有効化
4. 認証情報 → APIキーを作成
5. `src/.env` の `GOOGLE_BOOKS_API_KEY` に設定

---

## 開発フェーズ

- **Phase 1 (MVP)**: 認証・書籍検索・本棚・Note機能
- **Phase 2**: コメント・星評価・カスタム棚
- **Phase 3**: OAuth・多言語対応・通知
