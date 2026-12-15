import sqlite3, re, sys
con = sqlite3.connect("tender_analysis.db")
sql = open("queries.sql").read()
blocks = [b.strip() for b in re.split(r"\n(?=-- Q\d+\.)", sql) if b.strip().startswith("-- Q")]
out = []
for b in blocks:
    title = b.splitlines()[0][3:]
    cur = con.execute(b)
    cols = [d[0] for d in cur.description]
    rows = cur.fetchall()
    out.append(f"### {title}\n")
    out.append("| " + " | ".join(cols) + " |")
    out.append("|" + "---|" * len(cols))
    for r in rows:
        out.append("| " + " | ".join("" if x is None else str(x) for x in r) + " |")
    out.append("")
open("results.md", "w").write("\n".join(out))
print("\n".join(out))
