-- PostgreSQL Database Schema for a future Student Finance Tracker backend
-- This static frontend uses localStorage and does not connect directly to PostgreSQL.

CREATE TABLE transactions (
  id SERIAL PRIMARY KEY,
  description VARCHAR(120) NOT NULL,
  amount NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
  category VARCHAR(30) NOT NULL CHECK (category IN ('Food', 'Commute', 'Rent', 'Shopping', 'Miscellaneous')),
  bucket VARCHAR(10) NOT NULL CHECK (bucket IN ('Needs', 'Wants')),
  spent_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_transactions_date ON transactions (spent_date);

CREATE TABLE budget_limits (
  id SERIAL PRIMARY KEY,
  daily_limit NUMERIC(10, 2) NOT NULL DEFAULT 50.00,
  weekly_limit NUMERIC(10, 2) NOT NULL DEFAULT 250.00,
  monthly_limit NUMERIC(10, 2) NOT NULL DEFAULT 1000.00,
  currency_symbol VARCHAR(5) NOT NULL DEFAULT '$',
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
