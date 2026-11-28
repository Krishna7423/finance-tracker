# Finance Tracker

A beginner-friendly personal finance tracker built with HTML, CSS (Tailwind CSS), and vanilla JavaScript.

## Features

- Add, edit, and delete expenses
- Monthly dashboard and spending breakdown
- Needs versus Wants analysis
- Daily, weekly, and monthly budget limits
- Transaction search and filtering
- Lazy-loaded transaction history
- CSV export
- Currency selector
- Light and dark themes
- Browser-based localStorage persistence
- Optional PostgreSQL schema for future backend integration

## Run locally

Open `index.html` directly in a browser, or serve the folder with:

```bash
python -m http.server 8000
```

Then visit `http://localhost:8000`.

## Project structure

- `index.html` - dashboard and expense form
- `categories.html` - category and Needs/Wants views
- `limits.html` - budget limits and daily/weekly tracking
- `history.html` - searchable transaction history
- `script.js` - shared application logic and localStorage data layer
- `schema.sql` - optional PostgreSQL database schema
