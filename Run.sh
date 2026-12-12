pkill -f uvicorn
pkill -f app.bot
[ -d app ] || unzip -o dahnafareh.zip
sed -i 's/except Exception: await ws.close/except Exception as e: print("WS ERROR:", repr(e), flush=True); await ws.close/' app/server.py
pip install -q -r requirements.txt
docker start db || { docker run -d --name db -e POSTGRES_PASSWORD=pass -e POSTGRES_DB=dahna -p 5432:5432 postgres:16; sleep 20; docker exec -i db psql -U postgres -d dahna < migrations/001_init.sql; }
sleep 5
export DATABASE_URL=postgresql://postgres:pass@localhost/dahna
export WEBAPP_URL=https://$CODESPACE_NAME-8000.app.github.dev
uvicorn app.server:app --port 8000 &
sleep 5
gh codespace ports visibility 8000:public -c $CODESPACE_NAME
python -m app.bot
