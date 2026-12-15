import sqlite3, csv
con = sqlite3.connect("tender_analysis.db")
con.executescript(open("schema.sql").read())
for t in ["categories","vendors","tenders","bids"]:
    rows = list(csv.reader(open(f"data/{t}.csv")))
    h, r = rows[0], rows[1:]
    con.executemany(f"INSERT INTO {t} ({','.join(h)}) VALUES ({','.join('?'*len(h))})", r)
con.commit()
for t in ["categories","vendors","tenders","bids"]:
    print(t, con.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0])
