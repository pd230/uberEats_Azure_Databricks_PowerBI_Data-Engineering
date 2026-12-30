# Uber Eats synthetic mock API

Run locally:

1. `pip install -r requirements.txt`
2. Set environment variable `API_KEY` to a private value.
3. `uvicorn main:app --reload --port 8000`
4. Open `http://localhost:8000/docs`.

For Render: connect a GitHub repository with these files, choose Python web service, build command `pip install -r requirements.txt`, start command `uvicorn main:app --host 0.0.0.0 --port $PORT`, and set `API_KEY` as a secret environment variable. Use a persistent disk or external database if you need generated test records to survive redeploys or restarts.

Use `X-API-Key` in Swagger Authorize or API requests. Never commit a real API key. `GET /watermarks` calculates maximum timestamps from the JSON files dynamically. The POST test endpoint appends a payment with an existing order ID and a new timestamp, for incremental-load testing. It creates a new payment event, not a new order.
