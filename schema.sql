DROP TABLE IF EXISTS bids; DROP TABLE IF EXISTS tenders; DROP TABLE IF EXISTS vendors; DROP TABLE IF EXISTS categories;

CREATE TABLE categories (category_id INTEGER PRIMARY KEY, category_name TEXT NOT NULL, cost_factor REAL);
CREATE TABLE vendors   (vendor_id INTEGER PRIMARY KEY, vendor_name TEXT NOT NULL, city TEXT, is_msme INTEGER);
CREATE TABLE tenders   (tender_id INTEGER PRIMARY KEY, category_id INTEGER REFERENCES categories(category_id),
                        department TEXT, publish_date DATE, closing_date DATE, estimated_value REAL, status TEXT);
CREATE TABLE bids      (bid_id INTEGER PRIMARY KEY, tender_id INTEGER REFERENCES tenders(tender_id),
                        vendor_id INTEGER REFERENCES vendors(vendor_id), quoted_price REAL,
                        is_winner INTEGER, is_disqualified INTEGER);
CREATE INDEX idx_bids_tender ON bids(tender_id);
CREATE INDEX idx_bids_vendor ON bids(vendor_id);
CREATE INDEX idx_tenders_cat ON tenders(category_id);
