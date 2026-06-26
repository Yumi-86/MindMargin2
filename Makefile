# MindMargin - Makefile
# 使い方: make <コマンド>

.PHONY: help up down build restart ps logs shell fresh migrate seed

help: ## コマンド一覧を表示
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

# ===== Docker =====
up: ## コンテナを起動（バックグラウンド）
	docker compose up -d

down: ## コンテナを停止・削除
	docker compose down

build: ## イメージをビルドして起動
	docker compose up -d --build

restart: ## コンテナを再起動
	docker compose restart

ps: ## コンテナ状態を確認
	docker compose ps

logs: ## ログをリアルタイム表示
	docker compose logs -f

logs-app: ## appコンテナのログ
	docker compose logs -f app

logs-web: ## webコンテナのログ
	docker compose logs -f web

# ===== Laravel =====
shell: ## appコンテナに入る
	docker compose exec app bash

install: ## Laravel初回セットアップ（Laravelインストール後に実行）
	docker compose exec app composer install
	docker compose exec app cp .env.example .env
	docker compose exec app php artisan key:generate
	docker compose exec app npm install
	docker compose exec app npm run build

migrate: ## マイグレーション実行
	docker compose exec app php artisan migrate

migrate-fresh: ## DBをリセットしてマイグレーション再実行（開発用）
	docker compose exec app php artisan migrate:fresh

seed: ## シーダー実行
	docker compose exec app php artisan db:seed

fresh: ## migrate:fresh + seed（開発用リセット）
	docker compose exec app php artisan migrate:fresh --seed

tinker: ## Laravel Tinker起動
	docker compose exec app php artisan tinker

cache-clear: ## キャッシュ全クリア
	docker compose exec app php artisan cache:clear
	docker compose exec app php artisan config:clear
	docker compose exec app php artisan route:clear
	docker compose exec app php artisan view:clear

npm-dev: ## Viteで開発ビルド（ウォッチ）
	docker compose exec app npm run dev

npm-build: ## 本番用ビルド
	docker compose exec app npm run build
