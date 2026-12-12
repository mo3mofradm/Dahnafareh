docker start db
export DATABASE_URL=postgresql://postgres:pass@localhost/dahna
export WEBAPP_URL=https://$CODESPACE_NAME-8000.app.github.dev
uvicorn app.server:app --port 8000 &
sleep 5
gh codespace ports visibility 8000:public -c $CODESPACE_NAME
python -m app.bot
