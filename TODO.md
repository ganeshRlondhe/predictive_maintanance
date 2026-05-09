# TODO

- [x] Inspect chart.js files and dashboard HTML pages.
- [x] Stabilize Chart.js loading and chart update guards in:
  - [x] c:/Users/antri/Desktop/project/frontend/chart.js
  - [x] c:/Users/antri/Desktop/project/backend/frontend/chart.js
- [ ] Add explicit Chart.js CDN include to `backend/frontend/dashboard_enhanced.html` (and optionally `frontend/dashboard_enhanced.html`) so Chart is guaranteed before `chart.js` executes.
- [ ] Remove/disable dynamic CDN injection from `backend/frontend/chart.js` & `frontend/chart.js` after HTML guarantees load.
- [ ] Re-test in browser and confirm console has no Chart.js errors.
