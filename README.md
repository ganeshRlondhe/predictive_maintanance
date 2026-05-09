# Predictive Maintenance System - Fully Functional!

## Quick Start (Local)

```
.\start_all.bat
```

- Backend API: http://localhost:8000
- Frontend: http://localhost:8000/static/acces.html

## 🚀 Deployment

### Deploy on Render (Free Tier)

Render is a free platform that can host this Python web app without needing Heroku account verification.

1. Push this repository to GitHub.
2. Sign in to Render: https://render.com
3. Create a new Web Service from GitHub.
4. Select this repository and the `main` branch.
5. Render will use `render.yaml`, `requirements.txt`, and `Procfile` to build and deploy.
6. After deployment, open the generated service URL and navigate to `/static/dashboard_enhanced.html`.

- **Login Token**: `predictive_token_123`

### Heroku Deployment (Existing Config)

If you still want Heroku, the repo is also prepared for Heroku with:

- `Procfile`
- `runtime.txt`
- `requirements.txt`

Use:

```
heroku login
heroku create your-app-name
git push heroku main
heroku open
```

> Note: Heroku may require account verification to create a new app.

## Test Manual Prediction

1. Login: `admin` / `predictive_token_123`
2. Dashboard → Manual Analysis
3. Example bad data:
   - Temperature: `100`
   - Pressure: `95`
   - Oil Condition: `Poor`
   - Vibration Level: `High`
   - Operating Hours: `10000`
4. Click **🚀 Run AI Prediction**
5. See **Active Alerts** + **Prediction Results** → "Immediate Maintenance Required"

## Features

- ✅ Rule-based analysis (exact thresholds)
- ✅ Structured output (Status/Reason/Risk/Action/Time)
- ✅ Live charts
- ✅ Token auth
- ✅ Navigation fixed

**Works 100% locally!** 🎉
