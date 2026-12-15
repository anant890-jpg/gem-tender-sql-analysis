"""Generate a SYNTHETIC government-tender dataset (modelled on GeM-style procurement).
No real tender, vendor or buyer data is used. Seeded for reproducibility."""
import csv, random, datetime as dt
random.seed(42)

categories = [
    (1, "IT Hardware", 1.00), (2, "Office Furniture", 0.85), (3, "Stationery", 0.60),
    (4, "Electrical Equipment", 0.95), (5, "Housekeeping Services", 0.75),
    (6, "Vehicle Hiring", 0.90), (7, "Medical Consumables", 1.10), (8, "Civil Works", 1.30),
]
departments = ["Public Works", "Health", "Education", "Municipal Corp", "Police", "Water Board", "Transport"]
cities = ["Lucknow", "Kanpur", "Varanasi", "Prayagraj", "Agra", "Noida", "Gorakhpur", "Meerut"]
vendor_names = [f"Vendor {chr(65+i)}{chr(65+j)} Enterprises" for i in range(6) for j in range(5)]

vendors = [(i+1, n, random.choice(cities), random.choice([0,1,1,1])) for i, n in enumerate(vendor_names)]  # msme flag

tenders, bids = [], []
bid_id = 1
start = dt.date(2024, 1, 1)
for tid in range(1, 301):
    cat = random.choice(categories)
    pub = start + dt.timedelta(days=random.randint(0, 700))
    close = pub + dt.timedelta(days=random.choice([7, 10, 14, 21]))
    est = round(random.uniform(0.5, 60) * 100000 * cat[2], -3)
    dept = random.choice(departments)
    n_bids = random.choices([0,1,2,3,4,5,6,7], weights=[4,10,18,22,20,14,8,4])[0]
    status = "Cancelled" if n_bids == 0 else ("Cancelled" if random.random() < 0.05 else "Awarded")
    tenders.append((tid, cat[0], dept, pub.isoformat(), close.isoformat(), est, status))
    if n_bids:
        participants = random.sample(vendors, n_bids)
        quotes = []
        for v in participants:
            q = round(est * random.uniform(0.82, 1.08), -2)
            quotes.append((v[0], q))
        winner = min(quotes, key=lambda x: x[1])[0]
        for vid, q in quotes:
            bids.append((bid_id, tid, vid, q, 1 if (vid == winner and status == "Awarded") else 0,
                         random.choice([0,0,0,1])))  # disqualified flag
            bid_id += 1

def write(name, header, rows):
    with open(f"data/{name}.csv", "w", newline="") as f:
        w = csv.writer(f); w.writerow(header); w.writerows(rows)

write("categories", ["category_id","category_name","cost_factor"], categories)
write("vendors", ["vendor_id","vendor_name","city","is_msme"], vendors)
write("tenders", ["tender_id","category_id","department","publish_date","closing_date","estimated_value","status"], tenders)
write("bids", ["bid_id","tender_id","vendor_id","quoted_price","is_winner","is_disqualified"], bids)
print(len(tenders), "tenders;", len(bids), "bids;", len(vendors), "vendors")
