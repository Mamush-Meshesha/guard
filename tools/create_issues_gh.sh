#!/usr/bin/env bash
REPO="${GITHUB_REPO:-Mamush-Meshesha/guard}"

create() {
  title="$1"
  body="$2"
  labels="$3"
  echo "Creating: $title"
  gh issue create --repo "$REPO" --title "$title" --body "$body" --label "$labels" || echo "❌ Failed: $title"
}

create "Project init & setup" "Setup repo structure: backend/, dashboard/, docs/. Add README, LICENSE, and .gitignore. Estimate: 2h" "setup"
create "Environment setup" "Add Python venv + Node.js setup. Create docker-compose.yml with PostgreSQL and .env.template. Estimate: 4h" "infra"
create "AI Model Wrapper" "Load Hugging Face model Davlan/xlm-roberta-base-amharic-sentiment. Expose detect(text)->label,confidence. Estimate: 4h" "backend,ai"
create "FastAPI Backend" "Create FastAPI app with POST /analyze to receive text and return model results. Estimate: 4h" "backend,api"
create "Database Integration" "Add SQLAlchemy models for posts(id,text,source,label,confidence,created_at,status). Estimate: 4h" "backend,db"
create "Telegram Listener" "Use Telethon to listen to configured channels and push messages to backend ingestion. Estimate: 8h" "telegram,ingestion"
create "Next.js Dashboard" "Initialize Next.js app with Tailwind. Create Home, Posts, Analytics pages. Estimate: 6h" "frontend,dashboard"
create "Posts View UI" "Fetch posts via API, display text, label, and highlight. Add pagination. Estimate: 6h" "frontend,ui"
create "Review Flow" "Add Confirm/Reject buttons on post detail, update backend review status. Estimate: 4h" "moderation"
create "Alerts System" "Send Telegram/Email alert for high-confidence racist content. Configurable threshold. Estimate: 4h" "alerts"
create "Analytics & Reports" "Show top keywords, daily/weekly trend chart, and export CSV. Estimate: 6h" "analytics"
create "Docs & README" "Add setup guide, API docs, and how to retrain model later. Estimate: 3h" "docs"
