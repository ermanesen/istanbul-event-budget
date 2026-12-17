import sqlite3
from pathlib import Path

db = sqlite3.connect(':memory:')
db.execute('PRAGMA foreign_keys = ON')
sql = Path(__file__).with_name('analysis.sql').read_text()
for statement in sql.split(';'):
    if statement.strip():
        result = db.execute(statement)
        if result.description:
            print(*(column[0] for column in result.description))
            for row in result:
                print(*row)
assert db.execute('SELECT COUNT(*), SUM(eur) FROM costs').fetchone() == (5, 10000)
